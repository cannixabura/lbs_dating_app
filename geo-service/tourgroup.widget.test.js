// 旅行團主畫面小工具：動作憑證（收到、我到了）與無聲推播
const test = require('node:test');
const assert = require('node:assert');
const { run } = require('./mini_redis');
const api = require('./tourgroup_api');
const tg = require('./tourgroup');

let now = Date.UTC(2026, 10, 27, 1, 0);
const pushes = [];
const tour = api.create({
    cmd: async (c) => run(c),
    pipe: async (cs) => cs.map((c) => run(c)),
    verifyCaller: async (req) => req.uid,
    isDisallowed: () => false,
    push: async (uids, title, body, data, opts) => { pushes.push({ uids, data, silent: !!(opts && opts.silent) }); return uids.length; },
    langOf: () => 'zh-Hant',
    localize: (l, t) => t,
    db: () => ({ ref: () => ({ transaction: async () => ({ committed: true }) }) }),
    verifyAppleJws: (j) => JSON.parse(j),
    receiptKey: (s, id) => `g_${id}`,
    playPurchase: async () => ({ purchaseState: 0 }),
    clock: () => now,
    llm: async () => null,
});

async function call(uid, action, body = {}) {
    let out, code = 200;
    const res = { status: (c) => { code = c; return res; }, json: (x) => { out = x; return res; }, send: (x) => { out = x; return res; } };
    await tour.handle({ method: 'POST', uid, headers: {}, body: { action, ...body } }, res);
    return { ...out, http: code };
}
const widget = (tok, op, id, extra = {}) => call(undefined, 'widget', { ...tok, op, id, ...extra });

test('小工具：憑證只能幫自己按收到、我到了；偽造、過期、退團都不行', async () => {
    const g0 = (await call('w_leader', 'create', { name: '小工具測試團', color: 'blue', days: 2, tz: 'Asia/Tokyo' })).group;
    const v = Number(new URL(g0.qr).searchParams.get('v'));
    assert.equal((await call('w_m1', 'join', { code: g0.code, v })).success, true);
    assert.equal((await call('w_m2', 'join', { code: g0.code, v })).success, true);

    // 有放小工具的人（status 帶 w: 1）才收到無聲推播
    await call('w_m1', 'status', { w: 1 });
    await call('w_m2', 'status');
    const tok = (await call('w_m1', 'status', { w: 1 })).group.wtoken;
    assert.equal(tok.uid, 'w_m1');
    assert.equal(tok.code, g0.code);
    assert.ok(tok.exp > now);

    pushes.length = 0;
    const r = await call('w_leader', 'call', { at: now + 15 * 60000, tz: 'Asia/Tokyo', place: '雷門', lat: 35.71, lng: 139.79 });
    const callId = r.group.call.id;
    const silent = pushes.filter((p) => p.silent);
    assert.equal(silent.length, 1);
    assert.deepEqual(silent[0].uids, ['w_m1']);
    assert.equal(silent[0].data.type, 'tgroup_wsync');

    // 按收到：成功，名單上變成收到
    assert.equal((await widget(tok, 'ack', callId)).success, true);
    const roster = (await call('w_leader', 'status')).group.callRoster.rows;
    assert.equal(roster.find((m) => m.uid === 'w_m1').state, 'ack');
    assert.notEqual(roster.find((m) => m.uid === 'w_m2').state, 'ack');

    // 偽造：改 uid、改簽章、不支援的動作
    assert.equal((await widget({ ...tok, uid: 'w_m2' }, 'ack', callId)).http, 401);
    assert.equal((await widget({ ...tok, t: tok.t.slice(0, -2) + 'xx' }, 'ack', callId)).http, 401);
    assert.equal((await widget(tok, 'lost', callId)).http, 400);
    // 舊的集合 id
    assert.equal((await widget(tok, 'ack', 'old')).code, 'ended');

    // 點名：我到了
    const roll = (await call('w_leader', 'rollcall', {})).group;
    assert.equal((await widget(tok, 'here', roll.rollId || (await call('w_m1', 'status')).group.roll.id)).success, true);
    const rr = (await call('w_leader', 'status')).group.rollRoster.rows;
    assert.equal(rr.find((m) => m.uid === 'w_m1').answer, 'here');

    // 團主的憑證不能用（小工具按鈕只給團員）
    const ltok = (await call('w_leader', 'status')).group.wtoken;
    assert.equal((await widget(ltok, 'ack', callId)).code, 'bad_request');

    // 退團後憑證失效
    await call('w_m1', 'leave');
    assert.equal((await widget(tok, 'ack', callId)).code, 'not_in_group');

    // 過期
    now = tok.exp + 1;
    assert.equal((await widget(tok, 'ack', callId)).http, 401);
});

test('小工具：憑證簽章', () => {
    const t = tg.widgetSign('s', 'u', 'ABCDEFGH', 5);
    assert.equal(tg.widgetCheck('s', { uid: 'u', code: 'ABCDEFGH', exp: 5, t }, 4), tg.isCode('ABCDEFGH'));
    assert.equal(tg.widgetCheck('other', { uid: 'u', code: 'ABCDEFGH', exp: 5, t }, 4), false);
    assert.equal(tg.widgetCheck('s', { uid: 'u', code: 'ABCDEFGH', exp: 5, t }, 6), false);
});
