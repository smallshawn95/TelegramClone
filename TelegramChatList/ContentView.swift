import SwiftUI

/// 底部分頁：聯絡人、通話、聊天、設定（預設選在「聊天」）
struct ContentView: View {
    @State private var selection = 2

    /// 分頁徽章只算沒有靜音的未讀數（和 Telegram 一樣）
    private var totalUnread: Int {
        Chat.samples
            .filter { !$0.isMuted }
            .reduce(0) { $0 + $1.unreadCount }
    }

    var body: some View {
        TabView(selection: $selection) {
            PlaceholderView(title: "聯絡人")
                .tabItem { Label("聯絡人", systemImage: "person.crop.circle.fill") }
                .tag(0)

            PlaceholderView(title: "通話")
                .tabItem { Label("通話", systemImage: "phone.fill") }
                .tag(1)

            ChatListView()
                .tabItem { Label("聊天", systemImage: "bubble.left.and.bubble.right.fill") }
                .badge(totalUnread)
                .tag(2)

            PlaceholderView(title: "設定")
                .tabItem { Label("設定", systemImage: "gearshape.fill") }
                .tag(3)
        }
        .tint(Color.telegramBlue)
    }
}

/// 聊天列表頁
struct ChatListView: View {
    @State private var searchText = ""

    private var filteredChats: [Chat] {
        guard !searchText.isEmpty else { return Chat.samples }
        return Chat.samples.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.lastMessage.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            // 進階版 1：ScrollView 實現上下捲動
            ScrollView {
                LazyVStack(spacing: 0) {
                    // 進階版 2：ForEach 顯示多筆資料
                    ForEach(filteredChats) { chat in
                        ChatRow(chat: chat)
                        // 分隔線從文字區開始（10 + 頭像 60 + 間距 10）
                        Divider()
                            .padding(.leading, 80)
                    }
                }
            }
            .navigationTitle("聊天")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText,
                        placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "搜尋")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("編輯") {}
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                    } label: {
                        Image(systemName: "square.and.pencil")
                    }
                }
            }
        }
    }
}

/// 其他分頁的佔位畫面
struct PlaceholderView: View {
    let title: String

    var body: some View {
        NavigationStack {
            Text(title)
                .foregroundStyle(.secondary)
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
