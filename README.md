# ScreenTimeRows

照著 iOS「設定 > 螢幕使用時間」那一頁重畫的表格練習。畫面上的數字都是寫死的示範資料，沒有接真實的使用時間。

![demo](media/demo.gif)

<p align="center">
  <img src="media/01_home_top.png" width="240">
  <img src="media/02_rows_middle.png" width="240">
  <img src="media/03_scrolled_bottom.png" width="240">
</p>

## 功能

- 最上方是每日平均和一週長條圖，長條圖用 `RoundedRectangle` 自己畫
- 「最常使用」每個 App 一列，有彩色 icon、使用時間和比例條
- 「限制」群組列出停用時間、App 限制、永遠允許
- 群組外框 `SectionBox` 是泛型 View，兩個群組共用

## 作業需求對照

海大 SwiftUI iOS 課，作業 #251（Row 表格進階版 1）。

| 需求 | 做法 | 檔案 |
|---|---|---|
| 模仿真實 App 的表格頁 | 模仿「設定 > 螢幕使用時間」：摘要卡、最常使用、限制，加上大標題導覽列 | `Sources/ScreenTimeRowsApp.swift` |
| row 是獨立的 View 型別 | `UsageRow`、`SettingRow` 各自是 struct，共用 `AppIcon` | `Sources/ScreenTimeRowsApp.swift` |
| 可以用 ScrollView 捲動 | 整頁放在 `ScrollView`，外層是 `NavigationStack` | `Sources/ScreenTimeRowsApp.swift` |

## 建置方式

需要 Xcode 26 以上，iOS 最低支援 18.0。

直接開 `ScreenTimeRows.xcodeproj`，選 iPhone 模擬器執行即可。

專案由 [XcodeGen](https://github.com/yonaskolb/XcodeGen) 的 `project.yml` 產生。想重新產生的話：

```bash
brew install xcodegen
xcodegen generate
```

UI 測試（`testDemoFlow` 會把主要操作流程走一遍）：在 Xcode 選 `ScreenTimeRows` scheme 後按 ⌘U，或用指令列。模擬器名稱換成你機器上有的，可用 `xcrun simctl list devices` 查。

```bash
xcodebuild test -project ScreenTimeRows.xcodeproj -scheme ScreenTimeRows \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

本專案由作者與 AI（Claude）協作開發。
