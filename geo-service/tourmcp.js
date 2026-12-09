// 旅行團 ChatGPT App：MCP server（Streamable HTTP、無狀態、匿名）
// ChatGPT ──MCP──▶ exports.tourMcp ──▶ Redis tdraft:*（7 天）──▶ 領隊手機 /d/<代碼> ──▶ 旅行團 App 認領開團
// 只寫 tdraft 開頭的 key；不碰 tgroup*、tvoucher*、城市低語任何資料。
// 官方 SDK 只在收到請求時才載入（index.js 的其他 function 冷啟動不受影響）。
// 計劃：tourchip/docs/chatgpt_app_plan.md

const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const td = require('./tourdraft');

const WIDGET_URI = 'ui://widget/tour-draft-v1.html';
const MIME = 'text/html;profile=mcp-app';
const SERVER_INFO = { name: 'tourchip', title: '旅行團 TourChip', version: '0.1.0' };

const NO_PII = 'Accepts itinerary content only (dates, meeting places and times, daily notes, hotels). Traveller personal data (names, phone numbers, emails, passport or ID numbers, rooming lists) is not accepted; '
    + 'rooming lists and member info can be imported later inside the TourChip app with "Aiya import" (艾婭匯入). Reminders such as "bring your passport" are fine.';

const STOP_SCHEMA = {
    type: 'object',
    additionalProperties: false,
    required: ['date', 'time', 'tz', 'place'],
    properties: {
        date: { type: 'string', description: 'YYYY-MM-DD local date of the meeting point, within the trip.' },
        time: { type: 'string', description: 'HH:MM local 24-hour time at the meeting place.' },
        tz: { type: 'string', description: 'IANA time zone of the meeting place, e.g. Asia/Taipei, Asia/Tokyo, Europe/Paris. Required for every stop.' },
        place: { type: 'string', description: 'Meeting spot, max 30 characters, e.g. "桃園機場第二航廈 3 號門".' },
        lat: { type: ['number', 'null'], description: 'Optional latitude; omit or null if unknown. Do not guess.' },
        lng: { type: ['number', 'null'], description: 'Optional longitude; omit or null if unknown.' },
        sub: { type: ['string', 'null'], description: 'Only for one sub-group: one of `subs`. null = whole group.' },
    },
};
const DAY_SCHEMA = {
    type: 'object',
    additionalProperties: false,
    required: ['date'],
    properties: {
        date: { type: 'string', description: 'YYYY-MM-DD, within the trip.' },
        note: { type: 'string', description: 'Practical notes for members that day (meals, what to bring), max 1000 characters. No personal data.' },
        hotel: {
            type: ['object', 'null'],
            additionalProperties: false,
            description: 'That night\'s hotel. No phone numbers.',
            properties: {
                name: { type: 'string', description: 'max 40 characters' },
                addr: { type: 'string', description: 'Local address, max 200 characters' },
                wifi: { type: 'string', description: 'max 80 characters' },
                breakfast: { type: 'string', description: 'e.g. "06:30–09:30 1F", max 60 characters' },
            },
        },
    },
};
const DRAFT_PROPS = {
    name: { type: 'string', description: 'Tour name, max 20 characters, e.g. "東京賞楓五日團".' },
    start: { type: 'string', description: 'Departure date YYYY-MM-DD (today to 90 days ahead).' },
    days: { type: 'integer', minimum: 1, maximum: 30, description: 'Trip length in days, counting the departure day.' },
    subs: { type: 'array', maxItems: 6, items: { type: 'string' }, description: 'Optional sub-groups such as buses, e.g. ["1 號車","2 號車"]; max 6, each max 10 characters.' },
    lang: { type: 'string', description: 'Language for the card UI, the user\'s conversation language as BCP 47 (zh-Hant, zh-Hans, en, ja, ko, ms, id, vi, th, pt, es, hi, fr, de, it, cs, pl, uk).' },
    stops: { type: 'array', maxItems: 60, items: STOP_SCHEMA, description: 'Meeting points (集合點) with explicit clock times. Each needs its local IANA time zone.' },
    day_cards: { type: 'array', maxItems: 30, items: DAY_SCHEMA, description: 'Optional per-day info: notes and hotel.' },
};

const VIEW_SCHEMA = {
    type: 'object',
    properties: {
        name: { type: 'string' }, start: { type: 'string' }, end: { type: 'string' }, days: { type: 'integer' },
        subs: { type: 'array', items: { type: 'string' } }, lang: { type: 'string' },
        stops: { type: 'array', items: { type: 'object' } }, day_cards: { type: 'array', items: { type: 'object' } },
        ends: { type: 'object' }, expires_at: { type: 'string' }, status: { type: 'string' },
    },
    required: ['name', 'start', 'days', 'status'],
};

const uiMeta = (invoking, invoked) => ({
    ui: { resourceUri: WIDGET_URI },
    'openai/outputTemplate': WIDGET_URI,
    'openai/toolInvocation/invoking': invoking,
    'openai/toolInvocation/invoked': invoked,
    securitySchemes: [{ type: 'noauth' }],
});

const TOOLS = [
    {
        name: 'create_tour_draft',
        title: '用旅行團開團（草稿）',
        description: 'For tour leaders, tour guides and local guides: turn an itinerary into a TourChip (旅行團) group draft and show a group card with a QR code. '
            + 'The leader then scans the QR code (or taps the button) on the card with their phone and the TourChip app creates the group (with meeting points and daily info) from the draft. '
            + 'The group itself is created in the app, not in the conversation. Every meeting point must include its local IANA time zone (e.g. Taipei stops Asia/Taipei, Tokyo stops Asia/Tokyo). '
            + 'Dissolve time is 23:59 of the last day in the last meeting point\'s time zone. ' + NO_PII
            + ' Validation errors name the field that needs a change.',
        inputSchema: { type: 'object', additionalProperties: false, required: ['name', 'start', 'days'], properties: DRAFT_PROPS },
        outputSchema: VIEW_SCHEMA,
        annotations: { title: '用旅行團開團（草稿）', readOnlyHint: false, destructiveHint: false, openWorldHint: false, idempotentHint: false },
        _meta: uiMeta('正在整理行程…', '草稿好了'),
    },
    {
        name: 'update_tour_draft',
        title: '修改旅行團草稿',
        description: 'Replace the whole content of the most recent TourChip group draft created by this same ChatGPT user, e.g. change dates or a meeting time, add meeting points, then show the updated card. '
            + 'Send the complete itinerary again, not just the change. Drafts that were already used to create a group cannot be changed. Only the user who created the draft can change it. ' + NO_PII,
        inputSchema: { type: 'object', additionalProperties: false, required: ['name', 'start', 'days'], properties: DRAFT_PROPS },
        outputSchema: VIEW_SCHEMA,
        annotations: { title: '修改旅行團草稿', readOnlyHint: false, destructiveHint: true, openWorldHint: false, idempotentHint: true },
        _meta: uiMeta('正在更新草稿…', '草稿更新好了'),
    },
    {
        name: 'get_tour_draft',
        title: '查看旅行團草稿',
        description: 'Show the card of the most recent TourChip group draft created by this same ChatGPT user (meeting points, daily info, whether it was already used). '
            + 'Only the user who created the draft can see it; it contains itinerary content only, no personal data.',
        inputSchema: { type: 'object', additionalProperties: false, properties: {} },
        outputSchema: VIEW_SCHEMA,
        annotations: { title: '查看旅行團草稿', readOnlyHint: true, destructiveHint: false, openWorldHint: false, idempotentHint: true },
        _meta: uiMeta('正在讀取草稿…', '草稿在這裡'),
    },
];

let widgetHtml = null;
const widget = () => (widgetHtml ??= fs.readFileSync(path.join(__dirname, 'tourmcp_widget.html'), 'utf8'));

const RESOURCE = {
    uri: WIDGET_URI,
    name: 'tour-draft-card',
    title: '旅行團團卡',
    description: 'TourChip group draft card: meeting points in local time, daily info, QR code and a button to open the TourChip app.',
    mimeType: MIME,
};
const RESOURCE_META = {
    ui: { prefersBorder: false, csp: { connectDomains: [], resourceDomains: [] } },
    'openai/widgetDescription': 'Shows the TourChip group draft card with a QR code; the leader opens it on their phone to create the group in the TourChip app.',
    'openai/widgetPrefersBorder': false,
};

/**
 * @param {object} d
 * @param {(cmd: any[]) => Promise<any>} d.cmd
 * @param {(cmds: any[][]) => Promise<any[]>} d.pipe
 * @param {(text: string) => boolean} [d.isDisallowed]
 * @param {(text: string) => Promise<string>} [d.qrSvg]  連結 → QR code SVG（預設用 qrcode 套件）
 * @param {() => number} [d.clock]
 */
function create(d) {
    const clock = d.clock || Date.now;
    const isDisallowed = d.isDisallowed || (() => false);
    const qrSvg = d.qrSvg || ((text) => require('qrcode').toString(text, { type: 'svg', margin: 1, errorCorrectionLevel: 'M', color: { dark: '#0d1230', light: '#ffffff' } }));

    const load = async (code) => {
        if (!td.isDraftCode(code)) return null;
        const raw = await d.cmd(['GET', td.KEY.draft(code)]);
        try { return raw ? JSON.parse(raw) : null; } catch (e) { return null; }
    };

    const fail = (message) => ({ isError: true, content: [{ type: 'text', text: message }] });

    // 草稿只綁在建立它的 ChatGPT 使用者（openai/subject 的雜湊）；沒有這個代碼就不能讀、改
    const ownerOf = (subject) => (subject ? crypto.createHash('sha256').update(String(subject)).digest('hex').slice(0, 24) : null);
    const NOT_FOUND = 'No draft from you was found, or it expired (drafts last 7 days). A new draft can be created with create_tour_draft. ／ 找不到你建立的草稿或已過期（7 天），請重新建立。';
    async function mine(subject) {
        const h = ownerOf(subject);
        if (!h) return null;
        const code = await d.cmd(['GET', td.KEY.own(h)]);
        const draft = code ? await load(code) : null;
        return draft && draft.owner === h ? { code, draft, h } : null;
    }

    // 回給 ChatGPT（模型看得到）的內容不含草稿代碼與連結；代碼、連結、QR code 只放在 _meta，給團卡畫面用
    async function shown(code, draft, verb) {
        const { code: _code, link, ...view } = td.draftView(code, draft);
        let svg = '';
        try { svg = await qrSvg(link); } catch (e) { console.warn('[旅行團 MCP] QR code 失敗:', e.message); }
        const stopsN = view.stops.length, daysN = view.day_cards.length;
        const used = view.status === 'claimed';
        return {
            structuredContent: view,
            content: [{
                type: 'text',
                text: `${verb} TourChip draft "${view.name}", ${view.start} → ${view.end} (${view.days} days), ${stopsN} meeting point(s), ${daysN} day card(s). `
                    + (used
                        ? 'This draft was already used to create a group in the app.'
                        : 'The leader can scan the QR code on the card with their phone (or tap the button on the card) to create the group in the TourChip app. The draft expires in 7 days.'),
            }],
            _meta: { qrSvg: svg, link, code },
        };
    }

    async function callTool(name, args, ctx) {
        const now = clock();
        const a = args || {};
        if (name === 'get_tour_draft') {
            const m = await mine(ctx.subject);
            if (!m) return fail(NOT_FOUND);
            return shown(m.code, m.draft, 'Here is');
        }
        if (name === 'create_tour_draft') {
            // 有 ChatGPT 匿名使用者代碼就按代碼限流（只存雜湊），同一個 IP 另有較寬的總上限
            const owner = ownerOf(ctx.subject);
            const limits = owner
                ? [[td.KEY.rl('s:' + owner), td.RATE_MAX], [td.KEY.rl(ctx.ip), td.RATE_IP_MAX]]
                : [[td.KEY.rl(ctx.ip), td.RATE_MAX]];
            const counted = [];
            const undo = () => Promise.all(counted.map((k) => d.cmd(['DECR', k]).catch(() => 0)));
            for (const [k, max] of limits) {
                const n = Number(await d.cmd(['INCR', k]));
                counted.push(k);
                if (n === 1) await d.cmd(['EXPIRE', k, String(td.RATE_WINDOW_S)]);
                if (n > max) { await undo(); return fail('Too many drafts in the last hour; try again later. ／ 這一小時建立太多草稿了，請稍後再試。'); }
            }
            const c = td.cleanDraft(a, now, isDisallowed);
            if (!c.ok) { await undo(); return fail(`${c.field}: ${c.message}`); }
            let code = null;
            for (let i = 0; i < 5 && !code; i++) {
                const k = td.newDraftCode();
                const draft = { ...c.draft, owner, createdAt: now, updatedAt: now, status: 'pending', group: null };
                if ((await d.cmd(['SET', td.KEY.draft(k), JSON.stringify(draft), 'NX', 'EX', String(td.DRAFT_TTL_S)])) === 'OK') code = k;
            }
            if (!code) return fail('Could not save the draft, please try again.');
            if (owner) await d.cmd(['SET', td.KEY.own(owner), code, 'EX', String(td.DRAFT_TTL_S)]);
            await d.cmd(['HINCRBY', td.KEY.stats, 'created', '1']).catch(() => 0);
            return shown(code, await load(code), 'Created');
        }
        if (name === 'update_tour_draft') {
            const m = await mine(ctx.subject);
            if (!m) return fail(NOT_FOUND);
            const { code, draft: old } = m;
            if (old.status === 'claimed') return fail('This draft was already used to create a group; change the itinerary in the TourChip app instead. ／ 這份草稿已經開團了，請在旅行團 App 裡修改行程。');
            const c = td.cleanDraft(a, now, isDisallowed);
            if (!c.ok) return fail(`${c.field}: ${c.message}`);
            const draft = { ...c.draft, owner: m.h, createdAt: old.createdAt, updatedAt: now, status: 'pending', group: null };
            await d.cmd(['SET', td.KEY.draft(code), JSON.stringify(draft), 'EX', String(td.DRAFT_TTL_S)]);
            await d.cmd(['EXPIRE', td.KEY.own(m.h), String(td.DRAFT_TTL_S)]);
            await d.cmd(['HINCRBY', td.KEY.stats, 'updated', '1']).catch(() => 0);
            return shown(code, draft, 'Updated');
        }
        return fail(`Unknown tool: ${name}`);
    }

    /** 給 MCP SDK 用：每個請求建一個無狀態的 Server */
    function buildServer(ctx) {
        const { Server } = require('@modelcontextprotocol/sdk/server/index.js');
        const T = require('@modelcontextprotocol/sdk/types.js');
        const server = new Server(SERVER_INFO, {
            capabilities: { tools: {}, resources: {} },
            instructions: 'TourChip (旅行團) is a mobile app for tour leaders to gather their group: meeting calls, roll call, itinerary in local time. '
                + 'create_tour_draft turns an itinerary into a TourChip group draft; the leader scans the QR code on the card with their phone to create the group. ' + NO_PII,
        });
        server.setRequestHandler(T.ListToolsRequestSchema, async () => ({ tools: TOOLS }));
        server.setRequestHandler(T.CallToolRequestSchema, async (req) => {
            try {
                const sub = req.params._meta && req.params._meta['openai/subject'];
                return await callTool(req.params.name, req.params.arguments, { ...ctx, subject: typeof sub === 'string' && sub ? sub : null });
            } catch (e) {
                console.error('[旅行團 MCP] 工具失敗:', req.params.name, e);
                return fail('Server error, please try again later.');
            }
        });
        server.setRequestHandler(T.ListResourcesRequestSchema, async () => ({ resources: [{ ...RESOURCE, _meta: RESOURCE_META }] }));
        server.setRequestHandler(T.ListResourceTemplatesRequestSchema, async () => ({ resourceTemplates: [] }));
        server.setRequestHandler(T.ReadResourceRequestSchema, async (req) => {
            if (req.params.uri !== WIDGET_URI) throw new Error(`Unknown resource: ${req.params.uri}`);
            return { contents: [{ uri: WIDGET_URI, mimeType: MIME, text: widget(), _meta: RESOURCE_META }] };
        });
        return server;
    }

    /** HTTP 進入點（Firebase onRequest 或本機 http server；req.body 是已經解析好的 JSON） */
    async function handle(req, res) {
        const p = String(req.path || req.url || '/').split('?')[0];
        if (req.method === 'GET' && (p === '/' || p === '')) {
            return res.status(200).type('text/plain').send('TourChip MCP server. Connect ChatGPT to /mcp');
        }
        if (p !== '/mcp' && p !== '/mcp/') return res.status(404).json({ error: 'not_found' });
        if (req.method !== 'POST') {
            return res.status(405).set('Allow', 'POST').json({ jsonrpc: '2.0', error: { code: -32000, message: 'Method not allowed.' }, id: null });
        }
        const size = req.rawBody ? req.rawBody.length : Buffer.byteLength(JSON.stringify(req.body || {}));
        if (size > td.MAX_BODY) return res.status(413).json({ jsonrpc: '2.0', error: { code: -32600, message: 'Request too large (max 64 KB).' }, id: null });
        const { StreamableHTTPServerTransport } = require('@modelcontextprotocol/sdk/server/streamableHttp.js');
        const server = buildServer({ ip: td.clientIp(req) });
        const transport = new StreamableHTTPServerTransport({ sessionIdGenerator: undefined, enableJsonResponse: true });
        res.on('close', () => { transport.close().catch(() => 0); server.close().catch(() => 0); });
        try {
            await server.connect(transport);
            await transport.handleRequest(req, res, req.body);
        } catch (e) {
            console.error('[旅行團 MCP] 請求失敗:', e);
            if (!res.headersSent) res.status(500).json({ jsonrpc: '2.0', error: { code: -32603, message: 'Internal server error' }, id: null });
        }
    }

    return { handle, callTool, buildServer };
}

module.exports = { create, TOOLS, WIDGET_URI, MIME, RESOURCE, RESOURCE_META };
