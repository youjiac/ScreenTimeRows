import SwiftUI

@main
struct ScreenTimeRowsApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

/// 模仿 iOS 設定 > 螢幕使用時間
struct AppUsage: Identifiable {
    let id = UUID()
    let name: String
    let symbol: String
    let color: Color
    let minutes: Int
    let category: String
}

let usages: [AppUsage] = [
    .init(name: "Instagram", symbol: "camera.fill", color: .pink, minutes: 96, category: "社交"),
    .init(name: "YouTube", symbol: "play.rectangle.fill", color: .red, minutes: 74, category: "娛樂"),
    .init(name: "LINE", symbol: "message.fill", color: .green, minutes: 52, category: "社交"),
    .init(name: "Safari", symbol: "safari.fill", color: .blue, minutes: 31, category: "生產力"),
    .init(name: "Spotify", symbol: "music.note", color: .green, minutes: 25, category: "娛樂"),
    .init(name: "地圖", symbol: "map.fill", color: .teal, minutes: 12, category: "導航"),
    .init(name: "相機", symbol: "camera", color: .gray, minutes: 6, category: "創作")
]

let weekly: [Int] = [210, 185, 240, 198, 260, 320, 296]

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    SummaryCard()
                    SectionBox(title: "最常使用") {
                        ForEach(usages) { usage in
                            UsageRow(usage: usage, maxMinutes: usages.map(\.minutes).max() ?? 1)
                            if usage.id != usages.last?.id { Divider().padding(.leading, 56) }
                        }
                    }
                    SectionBox(title: "限制") {
                        SettingRow(symbol: "moon.fill", color: .indigo, title: "停用時間", value: "23:00–07:00")
                        Divider().padding(.leading, 56)
                        SettingRow(symbol: "hourglass", color: .orange, title: "App 限制", value: "社交 1 小時")
                        Divider().padding(.leading, 56)
                        SettingRow(symbol: "checkmark.shield.fill", color: .green, title: "永遠允許", value: "電話、訊息")
                            .accessibilityIdentifier("lastSettingRow")
                    }
                }
                .padding()
            }
            .accessibilityIdentifier("mainScroll")
            .background(Color(.systemGroupedBackground))
            .navigationTitle("螢幕使用時間")
        }
    }
}

struct SummaryCard: View {
    private let days = ["一", "二", "三", "四", "五", "六", "日"]

    var body: some View {
        let avg = weekly.reduce(0, +) / weekly.count
        VStack(alignment: .leading, spacing: 12) {
            Text("每日平均").font(.subheadline).foregroundStyle(.secondary)
            Text("\(avg / 60) 小時 \(avg % 60) 分鐘").font(.title.bold())
            HStack(alignment: .bottom, spacing: 10) {
                ForEach(Array(weekly.enumerated()), id: \.offset) { index, value in
                    VStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(index == weekly.count - 1 ? Color.blue : Color.blue.opacity(0.35))
                            .frame(height: CGFloat(value) / CGFloat(weekly.max()!) * 110)
                        Text(days[index]).font(.caption2).foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .frame(height: 130)
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 14))
    }
}

struct SectionBox<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.footnote)
                .foregroundStyle(.secondary)
                .padding(.leading, 16)
            VStack(spacing: 0) { content }
                .background(.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }
}

struct AppIcon: View {
    let symbol: String
    let color: Color

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: 30, height: 30)
            .background(color.gradient, in: RoundedRectangle(cornerRadius: 7))
    }
}

struct UsageRow: View {
    let usage: AppUsage
    let maxMinutes: Int

    var body: some View {
        HStack(spacing: 14) {
            AppIcon(symbol: usage.symbol, color: usage.color)
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(usage.name)
                    Spacer()
                    Text(usage.minutes >= 60 ? "\(usage.minutes / 60) 小時 \(usage.minutes % 60) 分" : "\(usage.minutes) 分鐘")
                        .foregroundStyle(.secondary)
                }
                GeometryReader { proxy in
                    Capsule()
                        .fill(usage.color.opacity(0.8))
                        .frame(width: proxy.size.width * CGFloat(usage.minutes) / CGFloat(maxMinutes))
                }
                .frame(height: 5)
            }
            Image(systemName: "chevron.right")
                .font(.footnote.bold())
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

struct SettingRow: View {
    let symbol: String
    let color: Color
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 14) {
            AppIcon(symbol: symbol, color: color)
            Text(title)
            Spacer()
            Text(value).foregroundStyle(.secondary)
            Image(systemName: "chevron.right")
                .font(.footnote.bold())
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

#Preview { ContentView() }
