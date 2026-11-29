import SwiftUI

/// 進階版 1：把聊天列表的一列定義成獨立的 SwiftUI View
struct ChatRow: View {
    let chat: Chat

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            AvatarView(chat: chat)

            VStack(alignment: .leading, spacing: 2) {
                titleLine
                messageLine
            }
            .padding(.top, 2)
        }
        .padding(.leading, 10)
        .padding(.trailing, 14)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(chat.isPinned ? Color(.secondarySystemBackground) : Color(.systemBackground))
        .contentShape(Rectangle())
    }

    // MARK: 第一行：類型圖示、名稱、認證、靜音 ... 勾勾、時間

    private var titleLine: some View {
        HStack(spacing: 4) {
            switch chat.kind {
            case .group:
                Image(systemName: "person.2.fill")
                    .font(.system(size: 13))
            case .channel:
                Image(systemName: "megaphone.fill")
                    .font(.system(size: 13))
            default:
                EmptyView()
            }

            Text(chat.name)
                .font(.system(size: 17, weight: .semibold))
                .lineLimit(1)

            if chat.isVerified {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.telegramBlue)
            }

            if chat.isMuted {
                Image(systemName: "speaker.slash.fill")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 6)

            if chat.isOutgoing {
                CheckmarksView(isRead: chat.isRead)
            }

            Text(chat.time)
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
        }
    }

    // MARK: 第二行：(發言者) 訊息內容 ... 未讀徽章或置頂圖釘

    private var messageLine: some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(alignment: .leading, spacing: 1) {
                if let sender = chat.sender {
                    Text(sender)
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Text(chat.lastMessage)
                        .lineLimit(1)
                } else {
                    Text(chat.lastMessage)
                        .lineLimit(2)
                }
            }
            .font(.system(size: 15))
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)

            if chat.unreadCount > 0 {
                UnreadBadge(count: chat.unreadCount, isMuted: chat.isMuted)
                    .padding(.top, 6)
            } else if chat.isPinned {
                Image(systemName: "pin.fill")
                    .font(.system(size: 14))
                    .rotationEffect(.degrees(45))
                    .foregroundStyle(Color(.systemGray3))
                    .padding(.top, 6)
            }
        }
        .frame(minHeight: 40, alignment: .top)
    }
}

/// 我傳出的訊息：單勾＝已送出，雙勾＝已讀
struct CheckmarksView: View {
    let isRead: Bool

    var body: some View {
        ZStack(alignment: .leading) {
            Image(systemName: "checkmark")
            if isRead {
                Image(systemName: "checkmark")
                    .offset(x: 5)
            }
        }
        .font(.system(size: 11, weight: .bold))
        .foregroundStyle(Color.telegramGreen)
        .padding(.trailing, isRead ? 5 : 0)
    }
}

/// 未讀數徽章：一般聊天藍色，靜音聊天灰色
struct UnreadBadge: View {
    let count: Int
    let isMuted: Bool

    private var text: String {
        count >= 1000 ? String(format: "%.1fK", Double(count) / 1000) : "\(count)"
    }

    var body: some View {
        Text(text)
            .font(.system(size: 14, weight: .medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 7)
            .frame(minWidth: 22, minHeight: 22)
            .background(
                Capsule().fill(isMuted ? Color(.systemGray3) : Color.telegramBlue)
            )
    }
}

// 基本版：用 VStack 手動排出多個 row
#Preview("基本版 VStack") {
    VStack(spacing: 0) {
        ChatRow(chat: Chat.samples[0])
        ChatRow(chat: Chat.samples[2])
        ChatRow(chat: Chat.samples[3])
        ChatRow(chat: Chat.samples[4])
    }
}
