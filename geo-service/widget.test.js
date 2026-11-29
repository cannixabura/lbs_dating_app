const test = require('node:test');
const assert = require('node:assert');
const w = require('./widget');

test('keys are 32 url-safe chars and validated', () => {
    const k = w.newKey();
    assert.ok(w.validKey(k));
    assert.ok(!w.validKey('short'));
    assert.ok(!w.validKey(k + '!'));
    assert.ok(!w.validKey(null));
});

test('day parts follow the city local time', () => {
    const utc = Date.UTC(2026, 10, 27, 0, 0); // 08:00 in Taipei
    assert.strictEqual(w.dayPart(480, utc), 'morning');
    assert.strictEqual(w.dayPart(480, utc + 6 * 3600e3), 'afternoon');
    assert.strictEqual(w.dayPart(480, utc + 12 * 3600e3), 'evening');
    assert.strictEqual(w.dayPart(480, utc + 17 * 3600e3), 'night');
    assert.strictEqual(w.localDay(480, Date.UTC(2026, 10, 27, 17, 0)), '2026-11-28');
});

test('cleanLine keeps the first line without quotes and caps length', () => {
    assert.strictEqual(w.cleanLine('「晚安，城市還醒著。」\n（備註）'), '晚安，城市還醒著。');
    assert.strictEqual(w.cleanLine('"Hello there"'), 'Hello there');
    assert.ok(Array.from(w.cleanLine('字'.repeat(300))).length <= 120);
    assert.strictEqual(w.cleanLine(''), '');
});

test('fallback lines exist for every part, other languages use English', () => {
    for (const p of ['morning', 'afternoon', 'evening', 'night']) {
        assert.ok(w.fallbackLine('zh-Hant', p));
        assert.strictEqual(w.fallbackLine('ko', p), w.fallbackLine('en', p));
    }
});

test('inbox counts only fresh glimmers, pending gifts and unlocked letters', () => {
    const now = 1_800_000_000_000;
    const c = w.inboxCounts({
        resonance: { a: now - 1000, b: now - 25 * 3600e3, c: 'x' },
        gifts: { g1: { status: 'pending' }, g2: { status: 'accepted' }, g3: null },
        timeWhispers: { t1: { unlockAt: now - 1 }, t2: { unlockAt: now + 1000 } },
        now,
    });
    assert.deepStrictEqual(c, { glimmers: 1, gifts: 1, letters: 1, total: 3 });
    assert.deepStrictEqual(w.inboxCounts({ now }), { glimmers: 0, gifts: 0, letters: 0, total: 0 });
});
