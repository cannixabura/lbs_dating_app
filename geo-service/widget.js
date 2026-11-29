// ============================================================================
// 桌面 Widget：城市心情天氣、艾婭今日一句、收件匣
//   - Widget 不讀定位、不打卡：只用使用者上次自己打卡時記下的城市代號（例如 taipei）
//   - 城市心情只算真人（示範對象不在 city_users 裡），少於 10 人只說「城市很安靜」
//   - 收件匣只回傳數量；Widget 沒有 Firebase 登入，用 App 註冊的隨機金鑰換 uid
//   - 艾婭今日一句：每種語言、每個時段每天產生一次（Claude Haiku），全部使用者共用
// ============================================================================

const crypto = require('crypto');

const KEY = {
    widget: (key) => `widget_key:${key}`,     // 金鑰 → uid
    ofUid: (uid) => `widget_key_of:${uid}`,   // uid → 金鑰（同一人重複註冊時沿用）
    line: (day, lang, part) => `widget_line4:${day}:${lang}:${part}`,
    lineLock: (day, lang, part) => `widget_line4_lock:${day}:${lang}:${part}`,
};
const LINE_TTL_SECONDS = 2 * 24 * 3600;
const GLIMMER_WINDOW_MS = 24 * 3600 * 1000; // 微光只算 24 小時內的（和 App 相同）
const MAX_LINE_CHARS = 120; // 以字形計（印地文一個字由好幾個碼位組成）

// 只寫一句話用的人設（完整的艾婭人設要求 JSON 回覆，不適合這裡）
const LINE_SYSTEM = `You are AIYA (艾婭), the gentle AI who lives in the pillar of light at the center of Quantum World in the app Mood Whisper, where people share how they feel tonight with strangers nearby. You speak like a warm, slightly poetic friend. You reply with plain text only.`;

const newKey = () => crypto.randomBytes(24).toString('base64url');
const validKey = (k) => typeof k === 'string' && /^[A-Za-z0-9_-]{32}$/.test(k);

/** 依城市當地時間分成早上、下午、晚上、深夜 */
function dayPart(utcOffsetMin, now = Date.now()) {
    const h = new Date(now + utcOffsetMin * 60000).getUTCHours();
    if (h >= 5 && h < 11) return 'morning';
    if (h >= 11 && h < 17) return 'afternoon';
    if (h >= 17 && h < 23) return 'evening';
    return 'night';
}

/** 城市當地日期（YYYY-MM-DD），換日時換一句 */
function localDay(utcOffsetMin, now = Date.now()) {
    return new Date(now + utcOffsetMin * 60000).toISOString().slice(0, 10);
}

const PART_TEXT = {
    morning: 'early morning, people are waking up and heading out',
    afternoon: 'the afternoon, people are busy at work or school',
    evening: 'the evening, people are heading home after the day',
    night: 'late at night, the city is quiet and some people can’t sleep',
};

function linePrompt(langName, part, seed) {
    return `Write one short line that AIYA would say to everyone who glances at the Mood Whisper home-screen widget. It is ${PART_TEXT[part]}.
Write it in ${langName}. At most 40 characters for Chinese or Japanese, 16 words for other languages. Warm, gentle, a little poetic, like a friend saying hi. No hashtags, no quotation marks, no emoji at the start, no advice about health or money, no mention of being an AI. Variation seed: ${seed}.
Reply with the line only.`;
}

/** 整理模型回覆：取第一行、去掉引號、限制長度 */
function cleanLine(text) {
    let s = String(text || '').split('\n').map((l) => l.trim()).find(Boolean) || '';
    if (/^[{\[]/.test(s)) return ''; // 不是一句話（例如 JSON），改用備用句
    s = s.replace(/^["'“”「『]+|["'“”」』]+$/g, '').trim();
    const g = Array.from(new Intl.Segmenter('und', { granularity: 'grapheme' }).segment(s), (x) => x.segment);
    return g.slice(0, MAX_LINE_CHARS).join('');
}

// 模型失敗時的備用句（依時段）；其他語言用英文
const FALLBACK = {
    'zh-Hant': { morning: '早安，今天也慢慢來就好。', afternoon: '午後的城市，有人和你一樣在努力。', evening: '辛苦了，晚上的風很溫柔。', night: '睡不著的話，城市也還醒著。' },
    'zh-Hans': { morning: '早安，今天也慢慢来就好。', afternoon: '午后的城市，有人和你一样在努力。', evening: '辛苦了，晚上的风很温柔。', night: '睡不着的话，城市也还醒着。' },
    ja: { morning: 'おはよう、今日もゆっくりでいいよ。', afternoon: '午後の街にも、がんばってる誰かがいる。', evening: 'おつかれさま、夜風がやさしいね。', night: '眠れない夜も、街はまだ起きてるよ。' },
    en: { morning: 'Good morning. Take today one step at a time.', afternoon: 'Somewhere in the city, someone is working hard too.', evening: 'Long day? The evening breeze is kind tonight.', night: 'Can’t sleep? The city is still awake with you.' },
};
const fallbackLine = (lang, part) => (FALLBACK[lang] || FALLBACK.en)[part];

/**
 * 收件匣數量（只有數字）
 * @param {{resonance?: object, gifts?: object, timeWhispers?: object, now: number}} d
 */
function inboxCounts({ resonance, gifts, timeWhispers, now }) {
    const glimmers = Object.values(resonance || {}).filter((at) => Number.isFinite(at) && now - at <= GLIMMER_WINDOW_MS).length;
    const giftCount = Object.values(gifts || {}).filter((g) => g && g.status === 'pending').length;
    const letters = Object.values(timeWhispers || {}).filter((w) => w && Number(w.unlockAt) <= now).length;
    return { glimmers, gifts: giftCount, letters, total: glimmers + giftCount + letters };
}

module.exports = { KEY, LINE_SYSTEM, LINE_TTL_SECONDS, GLIMMER_WINDOW_MS, newKey, validKey, dayPart, localDay, linePrompt, cleanLine, fallbackLine, inboxCounts };
