import SwiftUI

// MARK: - 顏色

extension Color {
    /// Telegram 主色藍
    static let telegramBlue = Color(red: 0.16, green: 0.55, blue: 0.91)
    /// 已讀勾勾的綠色
    static let telegramGreen = Color(red: 0.20, green: 0.70, blue: 0.35)
}

/// Telegram 沒有大頭照時使用的漸層頭像色盤
enum AvatarPalette {
    static let red    = [Color(red: 1.00, green: 0.53, blue: 0.47), Color(red: 0.89, green: 0.33, blue: 0.33)]
    static let orange = [Color(red: 1.00, green: 0.75, blue: 0.42), Color(red: 0.96, green: 0.55, blue: 0.24)]
    static let violet = [Color(red: 0.73, green: 0.60, blue: 1.00), Color(red: 0.55, green: 0.41, blue: 0.91)]
    static let green  = [Color(red: 0.60, green: 0.87, blue: 0.40), Color(red: 0.31, green: 0.72, blue: 0.29)]
    static let cyan   = [Color(red: 0.45, green: 0.86, blue: 0.95), Color(red: 0.22, green: 0.69, blue: 0.85)]
    static let blue   = [Color(red: 0.45, green: 0.74, blue: 1.00), Color(red: 0.20, green: 0.53, blue: 0.91)]
    static let pink   = [Color(red: 1.00, green: 0.55, blue: 0.75), Color(red: 0.89, green: 0.36, blue: 0.58)]
}

// MARK: - 資料模型

enum ChatKind {
    case user, group, channel, saved
}

struct Chat: Identifiable {
    let id = UUID()
    let name: String
    let lastMessage: String
    /// 群組裡最後一則訊息的發言者（私訊為 nil）
    var sender: String? = nil
    let time: String
    var unreadCount: Int = 0
    var isPinned = false
    var isMuted = false
    /// 最後一則訊息是不是我傳的（會顯示勾勾）
    var isOutgoing = false
    /// 我傳的訊息對方已讀（雙勾）
    var isRead = false
    var kind: ChatKind = .user
    var avatarColors: [Color] = AvatarPalette.blue
    var isVerified = false

    /// 頭像上的縮寫：英文取前兩個單字的字首，中文取第一個字
    var initials: String {
        let words = name.split(separator: " ")
        if words.count >= 2, let first = words[0].first, let second = words[1].first {
            return String([first, second]).uppercased()
        }
        return String(name.prefix(1)).uppercased()
    }
}

// MARK: - 假資料

extension Chat {
    static let samples: [Chat] = [
        Chat(name: "收藏的訊息",
             lastMessage: "SwiftUI ForEach 筆記.pdf",
             time: "15:20",
             isPinned: true,
             kind: .saved,
             avatarColors: AvatarPalette.cyan),
        Chat(name: "Telegram",
             lastMessage: "登入碼：52918。請勿將此代碼提供給任何人，即使對方自稱是 Telegram 官方人員。",
             time: "14:05",
             unreadCount: 1,
             isPinned: true,
             avatarColors: AvatarPalette.blue,
             isVerified: true),
        Chat(name: "彼得潘 App 課程",
             lastMessage: "作業 #251 記得用 ForEach 顯示多筆資料喔！",
             sender: "彼得潘",
             time: "13:47",
             unreadCount: 12,
             isPinned: true,
             kind: .group,
             avatarColors: AvatarPalette.orange),
        Chat(name: "媽媽",
             lastMessage: "好，晚上回家吃飯 🍚",
             time: "12:30",
             isOutgoing: true,
             isRead: true,
             avatarColors: AvatarPalette.pink),
        Chat(name: "iOS Developers TW",
             lastMessage: "有人升級 Xcode 之後 Preview 就壞掉嗎？",
             sender: "Kevin",
             time: "12:02",
             unreadCount: 328,
             isMuted: true,
             kind: .group,
             avatarColors: AvatarPalette.violet),
        Chat(name: "Swift News",
             lastMessage: "Swift Concurrency 一次看懂：async/await、Task 與 Actor",
             time: "11:15",
             unreadCount: 5,
             kind: .channel,
             avatarColors: AvatarPalette.red,
             isVerified: true),
        Chat(name: "小美",
             lastMessage: "明天要不要一起去看展？🎨",
             time: "10:48",
             unreadCount: 2,
             avatarColors: AvatarPalette.green),
        Chat(name: "阿哲",
             lastMessage: "我把 Figma 連結傳給你了",
             time: "09:21",
             isOutgoing: true,
             avatarColors: AvatarPalette.blue),
        Chat(name: "大學同學會",
             lastMessage: "📷 照片",
             sender: "阿凱",
             time: "08:56",
             unreadCount: 1204,
             isMuted: true,
             kind: .group,
             avatarColors: AvatarPalette.cyan),
        Chat(name: "Durov's Channel",
             lastMessage: "Telegram 現在支援更多表情符號反應 🎉",
             time: "昨天",
             kind: .channel,
             avatarColors: AvatarPalette.violet,
             isVerified: true),
        Chat(name: "公司專案群",
             lastMessage: "下午三點的會議改到四點，地點不變",
             sender: "PM Amy",
             time: "昨天",
             kind: .group,
             avatarColors: AvatarPalette.green),
        Chat(name: "房東陳先生",
             lastMessage: "這個月的水電費帳單在這裡，再麻煩你了",
             time: "週一",
             avatarColors: AvatarPalette.orange),
        Chat(name: "Coach Leo",
             lastMessage: "下週一記得練腿 💪",
             time: "週日",
             isOutgoing: true,
             isRead: true,
             avatarColors: AvatarPalette.red),
        Chat(name: "Apple Developer",
             lastMessage: "WWDC 精選影片已上線，快來看看最新的 SwiftUI 功能",
             time: "11/20",
             isMuted: true,
             kind: .channel,
             avatarColors: AvatarPalette.pink),
    ]
}
