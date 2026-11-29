import SwiftUI

/// 仿 Telegram 的預設頭像：漸層圓形 + 名字縮寫（收藏的訊息顯示書籤圖示）
struct AvatarView: View {
    let chat: Chat
    var size: CGFloat = 60

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(colors: chat.avatarColors,
                                   startPoint: .top,
                                   endPoint: .bottom)
                )

            if chat.kind == .saved {
                Image(systemName: "bookmark.fill")
                    .font(.system(size: size * 0.4))
            } else {
                Text(chat.initials)
                    .font(.system(size: size * 0.38, weight: .semibold))
            }
        }
        .foregroundStyle(.white)
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack {
        ForEach(Chat.samples.prefix(4)) { chat in
            AvatarView(chat: chat)
        }
    }
}
