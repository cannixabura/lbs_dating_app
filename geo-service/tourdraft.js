// 旅行團 ChatGPT App：開團草稿（純函式）
// ChatGPT 端只能做「草稿」：旅行團沒有帳號，團主一定要是手機上的 Firebase 匿名身分，
// 所以 ChatGPT 存一份草稿（tdraft:*，7 天），領隊用手機打開 /d/<代碼>，在 App 裡認領開團。
// 規則沿用 tourgroup.js 的 create、stop_add、day_set；Redis 只用 tdraft 開頭，不碰任何 tgroup*／低語團的資料。
// 計劃：tourchip/docs/chatgpt_app_plan.md

const tg = require('./tourgroup');

const DRAFT_LENGTH = tg.VOUCHER_LENGTH; // 10 碼，和團代碼同一套去掉易混字元的字母表
const DRAFT_TTL_S = 7 * 86400;
const DRAFT_GROUP_TTL_S = 60 * 86400;
const RATE_MAX = 20; // 每個使用者每小時最多建立幾份草稿（有 ChatGPT 匿名使用者代碼 openai/subject 就按代碼算，沒有就按 IP）
const RATE_IP_MAX = 600; // 有使用者代碼時，同一個 IP 的總上限（ChatGPT 的請求都從 OpenAI 的伺服器發出，很多人共用 IP）
const RATE_WINDOW_S = 3600;
const MAX_BODY = 64 * 1024;
const MAX_DAY_CARDS = tg.MAX_DAYS;
const LINK_BASE = tg.LINK_BASE;
const LANGS = ['zh-Hant', 'zh-Hans', 'en', 'ja', 'ko', 'ms', 'id', 'vi', 'th', 'pt', 'es', 'hi', 'fr', 'de', 'it', 'cs', 'pl', 'uk'];

const KEY = {
    draft: (code) => `tdraft:${code}`,
    claimed: (code) => `tdraft_claimed:${code}`, // 認領鎖：草稿代碼 → 團代碼（同一份只能開一次團）
    rl: (ip) => `tdraft_rl:${ip}`,
    own: (h) => `tdraft_own:${h}`, // ChatGPT 匿名使用者代碼的雜湊 → 他最近一份草稿的代碼（只有本人能讀、改）
    stats: 'tdraft_stats', // hash：created、updated、opened、claimed
    group: (code) => `tdraft_group:${code}`, // 團代碼 → 草稿代碼（評估用）
};

const isDraftCode = (s) => tg.isVoucherCode(s);
const newDraftCode = (random) => tg.newVoucherCode(random);
const draftLink = (code) => `${LINK_BASE}/d/${code}`;

/** 對話的語言 → App 支援的語言（zh-TW → zh-Hant、zh-CN → zh-Hans、其他取主要語言，不支援就英文） */
function normLang(raw) {
    const s = String(raw || '').trim().replace('_', '-');
    if (!s) return 'zh-Hant';
    if (LANGS.includes(s)) return s;
    const lower = s.toLowerCase();
    if (lower.startsWith('zh')) return /hans|cn|sg|my/.test(lower) ? 'zh-Hans' : 'zh-Hant';
    const base = lower.split('-')[0];
    return LANGS.includes(base) ? base : 'en';
}

// ---------- 擋個資 ----------
// ChatGPT 端不收、不存任何旅客個人資料：名單、電話、護照、身分證、Email、分房表。
// 只寫「帶護照」「慶生」是行程提醒，不算個資；要擋的是號碼、名單、分房（真的號碼另由 PASSPORT／TW_ID 抓）
const PII_WORDS = /護照(號碼|號|影本|資料)|身分證|身份證|分房|房號|房間分配|旅客名單|團員名單|旅客姓名|團員姓名|乘客名單|出生日期|passport\s*(no\b|number|#|copy|details)|rooming|room\s*list|room\s*assignment|guest\s*list|passenger\s*list|participant\s*list|name\s*list|date\s*of\s*birth|national\s*id|ID\s*number|パスポート(番号|のコピー)|部屋割り|名簿|旅券番号|여권\s*번호|명단|객실\s*배정|주민등록/i;
const EMAIL = /[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}/;
const TW_ID = /(^|[^A-Za-z0-9])[A-Z][12]\d{8}($|[^0-9])/;
const PASSPORT = /(^|[^A-Za-z0-9])[A-Z]{1,2}\d{7,8}($|[^0-9])/;
const DATES_TIMES = /\d{4}[-/.年]\d{1,2}[-/.月]\d{1,2}日?|\d{1,2}:\d{2}(:\d{2})?/g;

function looksLikePhone(text) {
    const s = String(text).replace(DATES_TIMES, ' ');
    const runs = s.match(/\+?\d[\d\s\-().]{6,}\d/g) || [];
    return runs.some((r) => r.replace(/\D/g, '').length >= 8);
}

/** 好幾行「名字＋房號」的樣子：分房表 */
function looksLikeRoomList(text) {
    const lines = String(text).split(/\n/).map((l) => l.trim()).filter(Boolean);
    const hits = lines.filter((l) => l.length <= 40 && (/^\d{3,4}\s*[:：\-－]?\s*\S/.test(l) || /\S\s*[:：\-－]?\s*\d{3,4}(號房|室|房)?$/.test(l)));
    return hits.length >= 5;
}

/**
 * 文字裡有沒有個資。wifi 欄位常有數字密碼，只檢查關鍵字與 Email。
 * @returns {string|null} 找到的種類（給錯誤訊息用）
 */
function personalData(text, { lenient = false } = {}) {
    const s = String(text || '');
    if (!s) return null;
    if (PII_WORDS.test(s)) return 'keyword';
    if (EMAIL.test(s)) return 'email';
    if (lenient) return null;
    if (TW_ID.test(s) || PASSPORT.test(s)) return 'id';
    if (looksLikePhone(s)) return 'phone';
    if (looksLikeRoomList(s)) return 'room_list';
    return null;
}

// ---------- 驗證 ----------
const err = (code, field, message) => ({ ok: false, code, field, message });
const PII_MESSAGE = 'Personal data is not accepted here (traveller names, phone numbers, emails, passport/ID numbers, rooming lists). '
    + 'The draft was not saved. After the group is created in the TourChip app, the rooming list can be imported there with Aiya (艾婭匯入). '
    + '／ 這裡不收旅客個資（姓名、電話、Email、護照、分房表），請拿掉後再試；分房表請開團後在旅行團 App 用「艾婭匯入」。';

const dateRange = (start, days) => ({ lo: start, hi: tg.addDays(start, days - 1) });
const inRange = (date, r) => tg.validDate(date) && date >= r.lo && date <= r.hi;
const isHm = (s) => typeof s === 'string' && /^([01]?\d|2[0-3]):[0-5]\d$/.test(s.trim());
const hm2 = (s) => s.trim().padStart(5, '0');
const isNum = (x) => x !== undefined && x !== null && x !== '';

/**
 * 檢查 ChatGPT 送來的行程，整理成草稿（還沒存）。
 * 欄位與上限沿用 tourgroup.js：團名 20 字、1～30 天、出發日今天到 90 天後、分組最多 6 組每組 10 字、
 * 集合點最多 60 個（地點 30 字、要有當地時區）、每日資訊（說明 1000 字、飯店名稱 40 字、地址 200 字、Wi-Fi 80 字、早餐 60 字）。
 * @param {object} input
 * @param {number} now
 * @param {(text: string) => boolean} [isDisallowed]
 * @returns {{ok: true, draft: object} | {ok: false, code: string, field: string, message: string}}
 */
function cleanDraft(input, now, isDisallowed = () => false) {
    const x = input && typeof input === 'object' ? input : {};
    const name = tg.clip(x.name, tg.MAX_NAME);
    if (!name) return err('name', 'name', 'name is required (max 20 characters). ／ 請給團名（最多 20 字）。');

    const start = String(x.start || '').trim();
    if (!tg.validDate(start)) return err('start', 'start', 'start must be a date YYYY-MM-DD. ／ 出發日格式要是 YYYY-MM-DD。');
    // 草稿不知道領隊手機的時區：容許「UTC 的昨天」到 90 天後（App 開團時會再用手機時區檢查一次）
    const todayUtc = new Date(now).toISOString().slice(0, 10);
    const lead = tg.dayDiff(todayUtc, start);
    if (lead < -1 || lead > tg.MAX_LEAD_DAYS) return err('start', 'start', `start must be between today and ${tg.MAX_LEAD_DAYS} days from now (today is ${todayUtc} UTC). ／ 出發日要在今天到 90 天後之間。`);

    const days = Number(x.days);
    if (!Number.isInteger(days) || days < 1 || days > tg.MAX_DAYS) return err('days', 'days', `days must be an integer 1–${tg.MAX_DAYS}, counting the departure day. ／ 天數要是 1～30（含出發當天）。`);
    const range = dateRange(start, days);

    const subs = tg.cleanSubs(Array.isArray(x.subs) ? x.subs : []);
    if (!subs.ok) return err('subs', 'subs', `subs: at most ${tg.MAX_SUBS} sub-groups (e.g. buses), each max ${tg.MAX_SUB_NAME} characters. ／ 分組最多 6 組、每組 10 字。`);

    const texts = [name, ...subs.subs]; // 要檢查個資與髒話的文字
    const lenientTexts = [];

    const rawStops = Array.isArray(x.stops) ? x.stops : [];
    if (!Array.isArray(x.stops) && isNum(x.stops)) return err('bad_request', 'stops', 'stops must be an array.');
    if (rawStops.length > tg.MAX_STOPS) return err('too_many', 'stops', `at most ${tg.MAX_STOPS} meeting points. ／ 集合點最多 60 個。`);
    const stops = [];
    for (let i = 0; i < rawStops.length; i++) {
        const s = rawStops[i] || {};
        const f = `stops[${i}]`;
        if (!inRange(s.date, range)) return err('time', `${f}.date`, `${f}.date must be YYYY-MM-DD between ${range.lo} and ${range.hi}. ／ 集合點日期要在行程內。`);
        if (!isHm(s.time)) return err('time', `${f}.time`, `${f}.time must be local 24-hour time HH:MM. ／ 時間要是當地 24 小時制 HH:MM。`);
        if (!tg.validTz(s.tz)) return err('tz', `${f}.tz`, `${f}.tz must be the IANA time zone of the meeting place, e.g. Asia/Taipei, Asia/Tokyo, Europe/Paris. ／ 每個集合點都要給當地的 IANA 時區。`);
        const place = tg.clip(s.place, tg.MAX_PLACE);
        if (!place) return err('place', `${f}.place`, `${f}.place is required (max ${tg.MAX_PLACE} characters, the meeting spot). ／ 請給集合地點（最多 30 字）。`);
        let lat = null, lng = null;
        if (isNum(s.lat) || isNum(s.lng)) {
            if (!tg.validPos(Number(s.lat), Number(s.lng))) return err('place', `${f}.lat`, `${f}.lat/lng are invalid; omit them if unknown.`);
            lat = Number(s.lat); lng = Number(s.lng);
        }
        let sub = null;
        if (isNum(s.sub)) {
            const byName = subs.subs.indexOf(tg.clip(s.sub, tg.MAX_SUB_NAME));
            const idx = Number.isInteger(s.sub) ? s.sub : byName;
            if (idx < 0 || idx >= subs.subs.length) return err('bad_request', `${f}.sub`, `${f}.sub must be one of subs (${subs.subs.join(', ') || 'none'}) or null for everyone.`);
            sub = subs.subs[idx];
        }
        const at = tg.localTimeToMs(s.date, hm2(s.time), s.tz);
        stops.push({ date: s.date, time: hm2(s.time), tz: s.tz, place, lat, lng, sub, at });
        texts.push(place);
    }
    stops.sort((a, b) => a.at - b.at);

    const rawDays = Array.isArray(x.day_cards) ? x.day_cards : [];
    if (rawDays.length > MAX_DAY_CARDS) return err('too_many', 'day_cards', `at most ${MAX_DAY_CARDS} day cards.`);
    const dayCards = [];
    for (let i = 0; i < rawDays.length; i++) {
        const c = rawDays[i] || {};
        const f = `day_cards[${i}]`;
        if (!inRange(c.date, range)) return err('bad_request', `${f}.date`, `${f}.date must be YYYY-MM-DD between ${range.lo} and ${range.hi}.`);
        if (dayCards.some((d) => d.date === c.date)) return err('bad_request', `${f}.date`, `${f}.date is duplicated; one card per date.`);
        const h = c.hotel && typeof c.hotel === 'object' ? c.hotel : null;
        // 飯店電話不收（ChatGPT 端一律不收電話號碼）
        const made = tg.makeDay({ date: c.date, note: c.note, hotel: h ? { name: h.name, addr: h.addr ?? h.address, wifi: h.wifi, breakfast: h.breakfast } : null, links: [] }, { startDate: start });
        if (!made.ok) return err('bad_request', f, `${f} is invalid.`);
        if (!made.card) continue;
        const card = { date: made.card.date, note: made.card.note, hotel: made.card.hotel ? { name: made.card.hotel.name, addr: made.card.hotel.addr, wifi: made.card.hotel.wifi, breakfast: made.card.hotel.breakfast } : null };
        dayCards.push(card);
        texts.push(card.note);
        if (card.hotel) { texts.push(card.hotel.name, card.hotel.addr, card.hotel.breakfast); lenientTexts.push(card.hotel.wifi); }
    }
    dayCards.sort((a, b) => (a.date < b.date ? -1 : 1));

    if (texts.some((t) => personalData(t)) || lenientTexts.some((t) => personalData(t, { lenient: true }))) return err('personal_data', 'input', PII_MESSAGE);
    if ([...texts, ...lenientTexts].filter(Boolean).some((t) => isDisallowed(t))) return err('filtered', 'input', 'Some text was blocked by the content filter; please rephrase. ／ 有文字被過濾，請換個說法。');

    return { ok: true, draft: { name, start, days, subs: subs.subs, lang: normLang(x.lang), stops, dayCards } };
}

/** 解散時間：結束日 23:59，以最後一個集合點的時區為準（沒有集合點：App 開團時用手機的時區） */
function draftEnds(d) {
    const end = tg.addDays(d.start, d.days - 1);
    const last = d.stops.length ? d.stops[d.stops.length - 1] : null;
    return { date: end, time: '23:59', tz: last ? last.tz : null };
}

/**
 * 給 ChatGPT（structuredContent）與 App（draft_get）看的草稿。
 * 精簡：模型會原文讀到。QR code 另外放 _meta。
 */
function draftView(code, d) {
    return {
        code,
        name: d.name,
        start: d.start,
        end: tg.addDays(d.start, d.days - 1),
        days: d.days,
        subs: d.subs,
        lang: d.lang,
        stops: d.stops.map((s) => ({ date: s.date, time: s.time, tz: s.tz, place: s.place, sub: s.sub, ...(s.lat !== null ? { lat: s.lat, lng: s.lng } : {}) })),
        day_cards: d.dayCards.map((c) => ({ date: c.date, note: c.note, hotel: c.hotel })),
        ends: draftEnds(d),
        link: draftLink(code),
        expires_at: new Date((d.updatedAt || d.createdAt) + DRAFT_TTL_S * 1000).toISOString(),
        status: d.status || 'pending',
    };
}

/**
 * 認領時把草稿的集合點與每日資訊換算到實際開的團。
 * 領隊在 App 可能改了出發日、天數或分組：集合點依「第幾天＋當地時刻」平移，分組依名稱對應（找不到就給全團），
 * 超出天數的丟掉。集合點用「想要的天數」為範圍（超過免費 3 天的部分買了天數券就會生效）。
 * @returns {{stops: object[], days: object[]}} stops 給 tg.makeStop、days 給 tg.makeDay 的輸入
 */
function shiftDraft(d, g) {
    const days = tg.tripDays(g);
    const out = { stops: [], days: [] };
    for (const s of d.stops || []) {
        const off = tg.dayDiff(d.start, s.date);
        if (off < 0 || off >= days) continue;
        const date = tg.addDays(g.startDate, off);
        const at = tg.localTimeToMs(date, s.time, s.tz);
        if (at === null) continue;
        const idx = s.sub ? (g.subs || []).indexOf(s.sub) : -1;
        out.stops.push({ at, tz: s.tz, place: s.place, lat: s.lat, lng: s.lng, sub: idx >= 0 ? idx : null });
    }
    for (const c of d.dayCards || []) {
        const off = tg.dayDiff(d.start, c.date);
        if (off < 0 || off >= days) continue;
        out.days.push({ date: tg.addDays(g.startDate, off), note: c.note, hotel: c.hotel, links: [] });
    }
    return out;
}

/** 呼叫者的 IP（Cloud Functions 前面有 Google 的負載平衡：取 X-Forwarded-For 第一個） */
function clientIp(req) {
    const xf = String(((req && req.headers) || {})['x-forwarded-for'] || '').split(',')[0].trim();
    const ip = xf || (req && (req.ip || (req.socket && req.socket.remoteAddress))) || 'unknown';
    return String(ip).slice(0, 64);
}

module.exports = {
    DRAFT_LENGTH, DRAFT_TTL_S, DRAFT_GROUP_TTL_S, RATE_MAX, RATE_IP_MAX, RATE_WINDOW_S, MAX_BODY, LANGS, KEY, PII_MESSAGE,
    isDraftCode, newDraftCode, draftLink, normLang, personalData, looksLikePhone, looksLikeRoomList,
    cleanDraft, draftEnds, draftView, shiftDraft, clientIp,
};
