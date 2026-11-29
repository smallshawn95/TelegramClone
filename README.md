<div align="center">

# 💬 TelegramClone

**用 SwiftUI 模仿製作 Telegram iOS 聊天列表頁面**

![Swift](https://img.shields.io/badge/Swift-5-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS%2017+-0D96F6?logo=swift&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-16+-147EFB?logo=xcode&logoColor=white)
![Platform](https://img.shields.io/badge/platform-iPhone-lightgrey?logo=apple)

</div>

---

## 📖 簡介

這是彼得潘 Swift iOS App 謎題 **#251「設計 SwiftUI row — 模仿製作 iOS App 表格頁面」** 的作業。

我選擇模仿 Telegram 的聊天列表。它的每一列資訊密度很高，有頭像、名稱、認證徽章、訊息預覽、時間、已讀勾勾、未讀數和置頂圖釘，很適合練習 SwiftUI 的 row 設計與版面堆疊。

所有頭像都比照 Telegram「沒有大頭照」時的樣式，用 **漸層圓形 + 名字縮寫** 繪製，專案不需要任何圖片素材。

## ✨ 功能特色

| 元素 | 說明 |
| --- | --- |
| 🎨 漸層頭像 | 7 組 Telegram 風格漸層色，英文名稱取兩個單字字首，中文取第一個字 |
| 🔖 收藏的訊息 | 以書籤圖示頭像顯示 |
| 👥 聊天類型 | 群組顯示 `person.2.fill`、頻道顯示 `megaphone.fill` 圖示 |
| ✅ 認證徽章 | 官方帳號、頻道名稱旁的藍色 `checkmark.seal.fill` |
| 🗣 群組發言者 | 群組的訊息預覽第一行顯示最後發言者 |
| ✔️ 已讀狀態 | 自己傳出的訊息：單勾＝已送出，雙勾＝已讀 |
| 🔵 未讀徽章 | 藍色膠囊；靜音聊天改為灰色；超過 1000 顯示為 `1.2K` |
| 🔇 靜音 | 名稱旁顯示 `speaker.slash.fill` |
| 📌 置頂 | 淺灰色背景，沒有未讀時顯示圖釘 |
| 🔍 搜尋 | 依名稱或訊息內容即時篩選 |
| 🗂 分頁列 | 聯絡人／通話／聊天／設定，「聊天」分頁顯示未靜音的未讀總數 |
| 🌙 深色模式 | 全部使用系統語意色，自動支援 Dark Mode |

## ✅ 作業需求對照

| 版本 | 需求 | 實作位置 |
| --- | --- | --- |
| 基本版 | 使用 SwiftUI 設計 row | [`ChatRow.swift`](TelegramChatList/ChatRow.swift) |
| 基本版 | 搭配 `VStack` 呈現多個 row | `ChatRow.swift` 底部的 `#Preview("基本版 VStack")` |
| 進階版 1 | 將 row 定義成獨立的 SwiftUI View 型別 | `struct ChatRow: View` |
| 進階版 1 | 搭配 `ScrollView` 實現上下捲動 | [`ContentView.swift`](TelegramChatList/ContentView.swift) 的 `ChatListView` |
| 進階版 2 | 使用 `ForEach` 顯示多筆資料 | `ForEach(filteredChats) { ChatRow(chat: $0) }` |

## 🧱 Row 版面結構

```text
HStack
├── AvatarView                      漸層圓形 + 縮寫（60 × 60）
└── VStack
    ├── titleLine (HStack)
    │   ├── 類型圖示 · 名稱 · 認證 · 靜音
    │   ├── Spacer
    │   └── CheckmarksView · 時間
    └── messageLine (HStack)
        ├── (發言者) 訊息預覽         最多 2 行
        ├── Spacer
        └── UnreadBadge 或 置頂圖釘
```

分隔線從文字區開始（左邊縮排 80pt，對齊頭像右側），和 Telegram 原生畫面一致。

## 🗃 資料模型

```swift
struct Chat: Identifiable {
    let id = UUID()
    let name: String
    let lastMessage: String
    var sender: String? = nil      // 群組最後發言者
    let time: String
    var unreadCount: Int = 0
    var isPinned = false
    var isMuted = false
    var isOutgoing = false         // 最後一則是我傳的
    var isRead = false             // 對方已讀（雙勾）
    var kind: ChatKind = .user     // .user / .group / .channel / .saved
    var avatarColors: [Color] = AvatarPalette.blue
    var isVerified = false
}
```

`Chat.samples` 內建 14 筆假資料，涵蓋上面所有狀態的組合。

## 📁 專案結構

```text
TelegramChatList/
├── TelegramChatList.xcodeproj
└── TelegramChatList/
    ├── TelegramChatListApp.swift   App 進入點
    ├── ContentView.swift           TabView、聊天列表頁、搜尋與導覽列
    ├── ChatRow.swift               聊天列、已讀勾勾、未讀徽章
    ├── AvatarView.swift            漸層縮寫頭像
    ├── Chat.swift                  資料模型、色盤與假資料
    └── Assets.xcassets             AccentColor（Telegram 藍）、AppIcon
```

## 🚀 執行方式

**需求**：macOS、Xcode 16 以上、iOS 17 以上的模擬器或實機

```bash
git clone https://github.com/smallshawn95/TelegramClone.git
cd TelegramClone
open TelegramChatList.xcodeproj
```

選擇任一 iPhone 模擬器，按 <kbd>⌘</kbd> + <kbd>R</kbd> 執行。

> 💡 要裝到實體 iPhone 時，請到 **Signing & Capabilities** 選擇自己的 Team，並視需要修改 Bundle Identifier（預設為 `com.example.TelegramChatList`）。

## 📚 參考

- [#251 設計 SwiftUI / Flutter row — 模仿製作 iOS / Android App 表格頁面](https://medium.com/%E5%BD%BC%E5%BE%97%E6%BD%98%E7%9A%84%E8%A9%A6%E7%85%89-%E5%8B%87%E8%80%85%E7%9A%84-100-%E9%81%93-swift-ios-app-%E8%AC%8E%E9%A1%8C/251-%E8%A8%AD%E8%A8%88-swiftui-row-%E6%A8%A1%E4%BB%BF%E8%A3%BD%E4%BD%9C-ios-app-%E8%A1%A8%E6%A0%BC%E9%A0%81%E9%9D%A2-872f16ae25c5)
- Telegram iOS App 聊天列表畫面

---

<div align="center">

本專案僅作為 SwiftUI 學習練習，與 Telegram 官方無關。

</div>
