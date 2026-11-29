// 桌面 Widget：城市心情天氣、艾婭今日一句、收件匣
// 不讀定位、不打卡：App 在使用者自己打卡時，透過 App Group 寫入城市代號、金鑰與翻譯好的文字（home_widget），
// Widget 每 30 分鐘向伺服器 widget 端點讀一次資料。

import SwiftUI
import WidgetKit

private let appGroup = "group.com.softchip.moodwhisper"
private let feedURL = URL(string: "https://asia-southeast1-mood-whisper-f7de9.cloudfunctions.net/widget")!

// MARK: - 資料

struct MoodShare: Decodable { let key: String; let percent: Int }
struct CityMood: Decodable { let quiet: Bool?; let moods: [MoodShare]? }
struct CityInfo: Decodable { let id: String; let name: String }
struct Inbox: Decodable { let glimmers: Int; let gifts: Int; let letters: Int; let total: Int }
struct Feed: Decodable { let city: CityInfo?; let mood: CityMood?; let line: String?; let inbox: Inbox? }
private struct FeedResponse: Decodable { let success: Bool; let data: Feed? }

struct FeedEntry: TimelineEntry {
    let date: Date
    let feed: Feed?
    let labels: [String: String]
}

private enum Store {
    static var defaults: UserDefaults? { UserDefaults(suiteName: appGroup) }
    static func string(_ key: String) -> String? { defaults?.string(forKey: key) }

    static var labels: [String: String] {
        guard let s = string("labels"), let d = s.data(using: .utf8),
              let obj = try? JSONSerialization.jsonObject(with: d) as? [String: String] else { return [:] }
        return obj
    }

    static var cachedFeed: Feed? {
        guard let d = defaults?.data(forKey: "feed_cache") else { return nil }
        return try? JSONDecoder().decode(Feed.self, from: d)
    }

    /// 向伺服器讀一次；失敗時沿用上次的資料
    static func fetch() async -> Feed? {
        var req = URLRequest(url: feedURL, timeoutInterval: 20)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let lang = string("lang") ?? "en"
        req.setValue(lang, forHTTPHeaderField: "Accept-Language")
        var body: [String: Any] = ["action": "feed", "lang": lang]
        if let city = string("city") { body["city"] = city }
        if let key = string("key") { body["key"] = key }
        req.httpBody = try? JSONSerialization.data(withJSONObject: body)
        do {
            let (data, resp) = try await URLSession.shared.data(for: req)
            guard (resp as? HTTPURLResponse)?.statusCode == 200,
                  let feed = try JSONDecoder().decode(FeedResponse.self, from: data).data else { return cachedFeed }
            if let encoded = try? JSONSerialization.data(withJSONObject: (try JSONSerialization.jsonObject(with: data) as? [String: Any])?["data"] ?? [:]) {
                defaults?.set(encoded, forKey: "feed_cache")
            }
            return feed
        } catch {
            return cachedFeed
        }
    }
}

struct FeedProvider: TimelineProvider {
    func placeholder(in context: Context) -> FeedEntry {
        FeedEntry(date: .now, feed: nil, labels: Store.labels)
    }

    func getSnapshot(in context: Context, completion: @escaping (FeedEntry) -> Void) {
        completion(FeedEntry(date: .now, feed: Store.cachedFeed, labels: Store.labels))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<FeedEntry>) -> Void) {
        Task {
            let feed = await Store.fetch()
            let entry = FeedEntry(date: .now, feed: feed, labels: Store.labels)
            completion(Timeline(entries: [entry], policy: .after(.now.addingTimeInterval(30 * 60))))
        }
    }
}

// MARK: - 外觀

private enum Night {
    static let bg = LinearGradient(colors: [Color(red: 0.106, green: 0.078, blue: 0.259), Color(red: 0.043, green: 0.039, blue: 0.122)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
    static let title = Color(red: 0.79, green: 0.76, blue: 1.0).opacity(0.75)
    static let text = Color(red: 0.95, green: 0.93, blue: 1.0)
    static let soft = Color(red: 0.89, green: 0.87, blue: 1.0).opacity(0.9)
    static let moods: [String: Color] = [
        "joy": Color(red: 1.0, green: 0.835, blue: 0.29), "sad": Color(red: 0.353, green: 0.722, blue: 1.0),
        "angry": Color(red: 1.0, green: 0.541, blue: 0.361), "calm": Color(red: 0.302, green: 0.89, blue: 0.627),
        "passion": Color(red: 1.0, green: 0.624, blue: 0.271), "love": Color(red: 1.0, green: 0.42, blue: 0.839),
        "other": Color(red: 0.663, green: 0.612, blue: 1.0),
    ]
}

private struct Card<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.system(size: 12, weight: .medium)).foregroundStyle(Night.title).lineLimit(1)
            content
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .containerBackground(for: .widget) { Night.bg }
    }
}

struct CityMoodView: View {
    let entry: FeedEntry
    var body: some View {
        let l = entry.labels
        Card(title: l["cityMoodTitle"] ?? String(localized: "widget.cityMood.name")) {
            if let city = entry.feed?.city {
                Text(city.name).font(.system(size: 22, weight: .bold)).foregroundStyle(Night.text).lineLimit(1)
                if let moods = entry.feed?.mood?.moods, entry.feed?.mood?.quiet == false, !moods.isEmpty {
                    ForEach(Array(moods.prefix(3).enumerated()), id: \.offset) { _, m in
                        HStack(spacing: 6) {
                            Circle().fill(Night.moods[m.key] ?? Night.text).frame(width: 7, height: 7)
                            Text(l[m.key] ?? m.key).foregroundStyle(Night.text)
                            Spacer(minLength: 4)
                            Text("\(m.percent)%").foregroundStyle(Night.moods[m.key] ?? Night.text).bold()
                        }.font(.system(size: 14))
                    }
                } else {
                    Text(l["quiet"] ?? "").font(.system(size: 13)).foregroundStyle(Night.soft)
                }
            } else {
                Text(l["noCity"] ?? String(localized: "widget.cityMood.desc")).font(.system(size: 13)).foregroundStyle(Night.soft)
            }
        }
    }
}

struct AiyaLineView: View {
    let entry: FeedEntry
    var body: some View {
        Card(title: entry.labels["aiyaTitle"] ?? String(localized: "widget.aiya.name")) {
            Text(entry.feed?.line ?? "…")
                .font(.system(size: 16)).foregroundStyle(Night.text).lineSpacing(3)
                .minimumScaleFactor(0.8)
        }
    }
}

struct InboxView: View {
    let entry: FeedEntry
    var body: some View {
        let l = entry.labels
        let inbox = entry.feed?.inbox
        Card(title: l["inboxTitle"] ?? String(localized: "widget.inbox.name")) {
            Text("\(inbox?.total ?? 0)").font(.system(size: 28, weight: .bold)).foregroundStyle(Night.text)
            if let inbox, inbox.total > 0 {
                ForEach([("glimmers", inbox.glimmers), ("gifts", inbox.gifts), ("letters", inbox.letters)].filter { $0.1 > 0 }, id: \.0) { key, n in
                    HStack {
                        Text(l[key] ?? key).foregroundStyle(Night.soft).lineLimit(1)
                        Spacer(minLength: 4)
                        Text("\(n)").foregroundStyle(Night.text).bold()
                    }.font(.system(size: 13))
                }
            } else {
                Text(l["inboxEmpty"] ?? "").font(.system(size: 13)).foregroundStyle(Night.soft)
            }
        }
    }
}

// MARK: - Widget

struct CityMoodWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "CityMoodWidget", provider: FeedProvider()) { CityMoodView(entry: $0) }
            .configurationDisplayName(String(localized: "widget.cityMood.name"))
            .description(String(localized: "widget.cityMood.desc"))
            .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct AiyaLineWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "AiyaLineWidget", provider: FeedProvider()) { AiyaLineView(entry: $0) }
            .configurationDisplayName(String(localized: "widget.aiya.name"))
            .description(String(localized: "widget.aiya.desc"))
            .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct InboxWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "InboxWidget", provider: FeedProvider()) { InboxView(entry: $0) }
            .configurationDisplayName(String(localized: "widget.inbox.name"))
            .description(String(localized: "widget.inbox.desc"))
            .supportedFamilies([.systemSmall])
    }
}

@main
struct CityWidgetsBundle: WidgetBundle {
    var body: some Widget {
        CityMoodWidget()
        AiyaLineWidget()
        InboxWidget()
    }
}
