import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }
                .tag(0)
            
            TaskWallView()
                .tabItem {
                    Label("任务墙", systemImage: "megaphone.fill")
                }
                .tag(1)
            
            WorkspaceView()
                .tabItem {
                    Label("创作", systemImage: "paintbrush.pointed.fill")
                }
                .tag(2)
            
            WorksWallView()
                .tabItem {
                    Label("作品墙", systemImage: "photo.art.frame")
                }
                .tag(3)
            
            ProfileView()
                .tabItem {
                    Label("我的", systemImage: "person.crop.circle.fill")
                }
                .tag(4)
        }
        .tint(Color.folkPrimary)
    }
}

#Preview {
    MainTabView()
        .environment(AppStore())
}
