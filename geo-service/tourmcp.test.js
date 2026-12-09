// 旅行團 ChatGPT App：草稿驗證（tourdraft.js）＋ MCP server（tourmcp.js，用 SDK 的記憶體傳輸實際走一次協定）
const test = require('node:test');
const assert = require('node:assert');
const { run } = require('./mini_redis');
const td = require('./tourdraft');
const tg = require('./tourgroup');
const mcp = require('./tourmcp');

const NOW = Date.UTC(2026, 10, 30, 2, 0); // 2026-11-30 10:00 台北

const base = () => ({
    name: '東京賞楓五日團',
    start: '2026-12-10',
    days: 5,
    subs: ['1 號車', '2 號車'],
    lang: 'zh-TW',
    stops: [
        { date: '2026-12-11', time: '09:00', tz: 'Asia/Tokyo', place: '新宿飯店大廳', sub: null },
        { date: '2026-12-10', time: '07:30', tz: 'Asia/Taipei', place: '桃園機場第二航廈 3 號門' },
        { date: '2026-12-12', time: '8:15', tz: 'Asia/Tokyo', place: '淺草雷門', sub: '2 號車', lat: 35.7112, lng: 139.7963 },
    ],
    day_cards: [{ date: '2026-12-10', note: '機上餐，晚餐自理', hotel: { name: '新宿王子飯店', address: '東京都新宿區歌舞伎町 1-30-1', wifi: 'PRINCE / 12345678', breakfast: '06:30–09:30 1F' } }],
});

test('cleanDraft：時區換算、排序、分組名稱、飯店欄位', () => {
    const r = td.cleanDraft(base(), NOW);
    assert.equal(r.ok, true, r.message);
    const d = r.draft;
    assert.equal(d.lang, 'zh-Hant');
    assert.deepEqual(d.stops.map((s) => s.place), ['桃園機場第二航廈 3 號門', '新宿飯店大廳', '淺草雷門']);
    assert.equal(d.stops[0].at, Date.UTC(2026, 11, 9, 23, 30)); // 台北 07:30 = UTC 前一天 23:30
    assert.equal(d.stops[1].at, Date.UTC(2026, 11, 11, 0, 0)); // 東京 09:00 = UTC 00:00
    assert.equal(d.stops[2].time, '08:15');
    assert.equal(d.stops[2].sub, '2 號車');
    assert.equal(d.dayCards[0].hotel.addr, '東京都新宿區歌舞伎町 1-30-1');
    assert.equal(d.dayCards[0].hotel.phone, undefined);
    const v = td.draftView('ABCDEFGHJK', { ...d, createdAt: NOW });
    assert.deepEqual(v.ends, { date: '2026-12-14', time: '23:59', tz: 'Asia/Tokyo' });
    assert.equal(v.link, 'https://tourchip.web.app/d/ABCDEFGHJK');
    assert.equal(v.expires_at, new Date(NOW + 7 * 86400000).toISOString());
    assert.equal(v.stops[0].at, undefined);
});

test('cleanDraft：不合法的欄位回清楚的錯誤', () => {
    const bad = (patch, field) => {
        const r = td.cleanDraft({ ...base(), ...patch }, NOW);
        assert.equal(r.ok, false);
        assert.ok(r.field.startsWith(field), `${r.field} vs ${field}`);
        assert.ok(r.message.length > 10);
        return r;
    };
    bad({ name: '  ' }, 'name');
    bad({ start: '2026/12/10' }, 'start');
    bad({ start: '2026-11-28' }, 'start'); // 已經過了
    bad({ start: '2027-04-01' }, 'start'); // 超過 90 天
    bad({ days: 31 }, 'days');
    bad({ days: 2.5 }, 'days');
    bad({ subs: ['a', 'b', 'c', 'd', 'e', 'f', 'g'] }, 'subs');
    bad({ stops: [{ date: '2026-12-15', time: '09:00', tz: 'Asia/Tokyo', place: 'x' }] }, 'stops[0].date'); // 第 6 天
    bad({ stops: [{ date: '2026-12-10', time: '25:00', tz: 'Asia/Tokyo', place: 'x' }] }, 'stops[0].time');
    bad({ stops: [{ date: '2026-12-10', time: '09:00', tz: 'Tokyo', place: 'x' }] }, 'stops[0].tz');
    bad({ stops: [{ date: '2026-12-10', time: '09:00', place: 'x' }] }, 'stops[0].tz');
    bad({ stops: [{ date: '2026-12-10', time: '09:00', tz: 'Asia/Tokyo', place: '' }] }, 'stops[0].place');
    bad({ stops: [{ date: '2026-12-10', time: '09:00', tz: 'Asia/Tokyo', place: 'x', sub: '3 號車' }] }, 'stops[0].sub');
    bad({ stops: [{ date: '2026-12-10', time: '09:00', tz: 'Asia/Tokyo', place: 'x', lat: 200, lng: 0 }] }, 'stops[0].lat');
    bad({ stops: Array.from({ length: 61 }, () => ({ date: '2026-12-10', time: '09:00', tz: 'Asia/Tokyo', place: 'x' })) }, 'stops');
    bad({ day_cards: [{ date: '2026-12-10', note: 'b' }, { date: '2026-12-10', note: 'a' }] }, 'day_cards[1].date');
    // 上限沿用 create：團名超過 20 字截斷、地點超過 30 字截斷
    const r = td.cleanDraft({ ...base(), name: '一'.repeat(30), stops: [{ date: '2026-12-10', time: '09:00', tz: 'Asia/Tokyo', place: '二'.repeat(40) }] }, NOW);
    assert.equal(r.draft.name.length, tg.MAX_NAME);
    assert.equal(r.draft.stops[0].place.length, tg.MAX_PLACE);
    // 出發日容許 UTC 的昨天（台灣早上 UTC 還是前一天）
    assert.equal(td.cleanDraft({ ...base(), start: '2026-11-29', stops: [], day_cards: [] }, NOW).ok, true);
});

test('cleanDraft：擋個資（名單、電話、Email、護照、身分證、分房表），Wi-Fi 密碼的數字不誤擋', () => {
    const pii = (note) => td.cleanDraft({ ...base(), day_cards: [{ date: '2026-12-10', note }] }, NOW);
    for (const note of ['旅客名單：王小明、李大華', '領隊電話 0912-345-678', '聯絡 amy@example.com', '護照號碼請帶好', '王小明 A123456789', 'Passport: K12345678', 'Rooming list attached',
        '301 王小明\n302 李大華\n303 陳美玲\n305 林志豪\n306 張雅婷']) {
        const r = pii(note);
        assert.equal(r.ok, false, note);
        assert.equal(r.code, 'personal_data', note);
        assert.match(r.message, /艾婭匯入/);
    }
    assert.equal(td.cleanDraft({ ...base(), stops: [{ date: '2026-12-10', time: '09:00', tz: 'Asia/Tokyo', place: '找 0987654321 先生' }] }, NOW).code, 'personal_data');
    // 日期、時間、Wi-Fi 密碼不算電話
    assert.equal(pii('2026-12-10 07:30 集合，13:00 午餐，2026/12/11 出發').ok, true);
    // 只是提醒帶護照、慶生，不算個資（2026-11-30 ChatGPT 實測誤擋）
    for (const ok of ['每天提醒大家帶護照', 'Bring your passport every day', 'パスポートを忘れずに', '여권 꼭 챙기세요', '今晚幫壽星慶生']) assert.equal(pii(ok).ok, true, ok);
    assert.equal(td.cleanDraft(base(), NOW).ok, true); // wifi 'PRINCE / 12345678'
    assert.equal(td.cleanDraft({ ...base(), day_cards: [{ date: '2026-12-10', hotel: { name: 'A', wifi: 'pw amy@example.com' } }] }, NOW).code, 'personal_data');
    // 髒話過濾
    assert.equal(td.cleanDraft({ ...base(), name: '髒話團' }, NOW, (t) => t.includes('髒話')).code, 'filtered');
});

test('normLang：對話語言 → App 的 18 種語言', () => {
    assert.equal(td.normLang('zh-TW'), 'zh-Hant');
    assert.equal(td.normLang('zh_CN'), 'zh-Hans');
    assert.equal(td.normLang('zh-Hans-CN'), 'zh-Hans');
    assert.equal(td.normLang('ja-JP'), 'ja');
    assert.equal(td.normLang('ko'), 'ko');
    assert.equal(td.normLang('sv'), 'en');
    assert.equal(td.normLang(''), 'zh-Hant');
});

test('shiftDraft：領隊改了出發日、天數、分組 → 集合點依第幾天平移、分組依名稱對應、超出天數丟掉', () => {
    const d = td.cleanDraft(base(), NOW).draft;
    const g = { startDate: '2026-12-12', days: 2, subs: ['2 號車'] };
    const out = td.shiftDraft(d, g);
    assert.equal(out.stops.length, 2); // 第 3 天被丟掉
    assert.equal(out.stops[0].at, tg.localTimeToMs('2026-12-12', '07:30', 'Asia/Taipei'));
    assert.equal(out.stops[1].at, tg.localTimeToMs('2026-12-13', '09:00', 'Asia/Tokyo'));
    assert.equal(out.days[0].date, '2026-12-12');
    const out2 = td.shiftDraft(d, { startDate: '2026-12-10', days: 5, subs: ['A', '2 號車'] });
    assert.equal(out2.stops[2].sub, 1);
    assert.equal(td.shiftDraft(d, { startDate: '2026-12-10', days: 5, subs: [] }).stops[2].sub, null);
});

test('clientIp：取 X-Forwarded-For 第一個', () => {
    assert.equal(td.clientIp({ headers: { 'x-forwarded-for': '1.2.3.4, 10.0.0.1' } }), '1.2.3.4');
    assert.equal(td.clientIp({ headers: {}, ip: '5.6.7.8' }), '5.6.7.8');
});

// ---------- MCP 協定（SDK Client ↔ Server，記憶體傳輸） ----------
let clock = NOW;
const server = mcp.create({ cmd: async (c) => run(c), pipe: async (cs) => cs.map((c) => run(c)), isDisallowed: (t) => String(t).includes('髒話'), qrSvg: async (s) => `<svg data-link="${s}"></svg>`, clock: () => clock });

async function connect(ip = '9.9.9.9') {
    const { Client } = require('@modelcontextprotocol/sdk/client/index.js');
    const { InMemoryTransport } = require('@modelcontextprotocol/sdk/inMemory.js');
    const [a, b] = InMemoryTransport.createLinkedPair();
    const s = server.buildServer({ ip });
    await s.connect(b);
    const client = new Client({ name: 'test', version: '1' });
    await client.connect(a);
    return client;
}

test('MCP：工具清單、annotations、_meta、UI 資源', async () => {
    const c = await connect();
    const { tools } = await c.listTools();
    assert.deepEqual(tools.map((t) => t.name), ['create_tour_draft', 'update_tour_draft', 'get_tour_draft']);
    for (const t of tools) {
        assert.equal(t._meta.ui.resourceUri, 'ui://widget/tour-draft-v1.html');
        assert.equal(t._meta['openai/outputTemplate'], 'ui://widget/tour-draft-v1.html');
        assert.deepEqual(t._meta.securitySchemes, [{ type: 'noauth' }]);
        assert.equal(typeof t.annotations.readOnlyHint, 'boolean');
        assert.equal(t.annotations.destructiveHint, t.name === 'update_tour_draft');
        assert.equal(t.annotations.openWorldHint, false);
        assert.ok(t._meta['openai/toolInvocation/invoking'].length <= 64);
        assert.match(t.description, /personal/i);
        assert.equal(JSON.stringify(t.inputSchema).includes('"code"'), false); // 不再用草稿代碼存取
    }
    assert.equal(tools.find((t) => t.name === 'get_tour_draft').annotations.readOnlyHint, true);
    assert.equal(tools.find((t) => t.name === 'create_tour_draft').annotations.readOnlyHint, false);
    const { resources } = await c.listResources();
    assert.equal(resources[0].mimeType, 'text/html;profile=mcp-app');
    const r = await c.readResource({ uri: 'ui://widget/tour-draft-v1.html' });
    assert.equal(r.contents[0].mimeType, 'text/html;profile=mcp-app');
    assert.match(r.contents[0].text, /ui\/initialize/);
    assert.match(r.contents[0].text, /ui\/notifications\/tool-result/);
    assert.doesNotMatch(r.contents[0].text, /<script[^>]+src=|<link[^>]+href=|https?:\/\//); // 不載入任何外部資源
    await c.close();
});

test('MCP：建立 → 讀取 → 修改 → 錯誤 → 到期；Redis 只寫 tdraft 開頭；代碼與連結不給模型', async () => {
    const c = await connect('1.1.1.1');
    const call = (name, args, sub = 'user-owner') => c.callTool({ name, arguments: args, ...(sub ? { _meta: { 'openai/subject': sub } } : {}) });
    let r = await call('create_tour_draft', base());
    assert.equal(r.isError, undefined, JSON.stringify(r.content));
    const v = r.structuredContent;
    const code = r._meta.code;
    assert.ok(td.isDraftCode(code));
    assert.equal(r._meta.link, `https://tourchip.web.app/d/${code}`);
    assert.equal(v.code, undefined);
    assert.equal(v.link, undefined);
    assert.equal(v.stops.length, 3);
    assert.equal(v.stops[0].time, '07:30');
    assert.equal(v.ends.tz, 'Asia/Tokyo');
    assert.equal(r._meta.qrSvg, `<svg data-link="https://tourchip.web.app/d/${code}"></svg>`);
    // 模型看得到的 structuredContent 與文字都不含草稿代碼、連結、QR
    const toModel = JSON.stringify(r.structuredContent) + JSON.stringify(r.content);
    assert.equal(toModel.includes(code), false);
    assert.equal(/tourchip\.web\.app|svg/.test(toModel), false);
    const draft = JSON.parse(run(['GET', `tdraft:${code}`]));
    assert.match(draft.owner, /^[0-9a-f]{24}$/); // 只存雜湊
    assert.equal(run(['GET', `tdraft_own:${draft.owner}`]), code);
    assert.equal(run(['HGET', 'tdraft_stats', 'created']), '1');

    r = await call('get_tour_draft', {});
    assert.equal(r.structuredContent.name, '東京賞楓五日團');
    assert.equal(r._meta.code, code);
    // 別的 ChatGPT 使用者、沒有使用者代碼：都看不到也改不了
    assert.equal((await call('get_tour_draft', {}, 'user-b')).isError, true);
    assert.equal((await call('get_tour_draft', {}, null)).isError, true);
    assert.equal((await call('update_tour_draft', base(), 'user-b')).isError, true);

    // 第三天改成 9:30 集合
    const next = base();
    next.stops[2].time = '09:30';
    r = await call('update_tour_draft', next);
    assert.equal(r.structuredContent.stops[2].time, '09:30');
    assert.equal(r._meta.code, code);
    assert.equal(run(['HGET', 'tdraft_stats', 'updated']), '1');

    // 錯誤回給模型看（isError + 指出哪個欄位）
    r = await call('create_tour_draft', { ...base(), stops: [{ date: '2026-12-10', time: '07:30', tz: 'Taipei', place: 'x' }] });
    assert.equal(r.isError, true);
    assert.match(r.content[0].text, /stops\[0\]\.tz/);
    r = await call('create_tour_draft', { ...base(), day_cards: [{ date: '2026-12-10', note: '旅客名單：王小明 0912345678' }] });
    assert.equal(r.isError, true);
    assert.match(r.content[0].text, /Aiya|艾婭/);
    assert.equal((await call('get_tour_draft', {})).structuredContent.stops[2].time, '09:30'); // 失敗的建立不影響原草稿

    // 已經認領的草稿不能改
    run(['SET', `tdraft:${code}`, JSON.stringify({ ...JSON.parse(run(['GET', `tdraft:${code}`])), status: 'claimed' })]);
    r = await call('update_tour_draft', base());
    assert.equal(r.isError, true);
    r = await call('get_tour_draft', {});
    assert.equal(r.structuredContent.status, 'claimed');
    // 7 天後（迷你 Redis 不會自己過期：模擬 key 消失）
    run(['DEL', `tdraft:${code}`]);
    r = await call('get_tour_draft', {});
    assert.equal(r.isError, true);
    assert.match(r.content[0].text, /expired/);
    await c.close();
});

test('MCP：每個 IP 每小時最多 20 份草稿（驗證失敗不算）', async () => {
    const c = await connect('2.2.2.2');
    for (let i = 0; i < 3; i++) assert.equal((await c.callTool({ name: 'create_tour_draft', arguments: { ...base(), days: 0 } })).isError, true);
    for (let i = 0; i < 20; i++) assert.equal((await c.callTool({ name: 'create_tour_draft', arguments: base() })).isError, undefined);
    const r = await c.callTool({ name: 'create_tour_draft', arguments: base() });
    assert.equal(r.isError, true);
    assert.match(r.content[0].text, /Too many/);
    // 別的 IP 不受影響
    const c2 = await connect('3.3.3.3');
    assert.equal((await c2.callTool({ name: 'create_tour_draft', arguments: base() })).isError, undefined);
    await c.close(); await c2.close();
});

test('MCP：有 ChatGPT 使用者代碼時按代碼限流，同一個 IP 的其他人不受影響', async () => {
    const c = await connect('4.4.4.4');
    const call = (sub) => c.callTool({ name: 'create_tour_draft', arguments: base(), _meta: { 'openai/subject': sub } });
    for (let i = 0; i < 20; i++) assert.equal((await call('user-a')).isError, undefined);
    const r = await call('user-a');
    assert.equal(r.isError, true);
    assert.match(r.content[0].text, /Too many/);
    assert.equal((await call('user-b')).isError, undefined); // 同 IP、不同人
    assert.equal(run(['GET', 'tdraft_rl:4.4.4.4']), '21'); // IP 總數照算（被擋的那次不算）
    assert.equal(run(['GET', 'tdraft_rl:s:user-a']), null); // 不存原始代碼，只存雜湊
    await c.close();
});

test('HTTP：GET / 說明、其他路徑 404、GET /mcp 405、超過 64 KB 拒絕', async () => {
    const calls = [];
    const res = () => {
        const r = { code: 0, body: null, headers: {} };
        r.status = (c) => { r.code = c; return r; };
        r.type = () => r;
        r.set = (k, v) => { r.headers[k] = v; return r; };
        r.send = (b) => { r.body = b; calls.push(r); return r; };
        r.json = (b) => { r.body = b; calls.push(r); return r; };
        r.on = () => r;
        return r;
    };
    let r = res(); await server.handle({ method: 'GET', path: '/', headers: {} }, r); assert.equal(r.code, 200);
    r = res(); await server.handle({ method: 'POST', path: '/other', headers: {} }, r); assert.equal(r.code, 404);
    r = res(); await server.handle({ method: 'GET', path: '/mcp', headers: {} }, r); assert.equal(r.code, 405);
    r = res(); await server.handle({ method: 'POST', path: '/mcp', headers: {}, rawBody: Buffer.alloc(65 * 1024) }, r); assert.equal(r.code, 413);
});
