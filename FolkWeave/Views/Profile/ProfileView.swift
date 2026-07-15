import SwiftUI

struct ProfileView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 个人信息头部
                    profileHeader
                    
                    // 统计数据
                    statsRow
                    
                    // 认证信息
                    certificationCard
                    
                    // v2.0: 成就徽章
                    achievementBadgesCard
                    
                    // v2.0: AI创作历史
                    aiCreationHistoryCard
                    
                    // 功能菜单
                    menuSection
                    
                    // 我的作品/任务
                    myContentSection
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .background(Color.folkBackground)
            .navigationTitle("个人中心")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // 设置
                    } label: {
                        Image(systemName: "gearshape")
                            .foregroundStyle(Color.folkDark)
                    }
                }
            }
        }
    }
    
    // MARK: - 个人信息头部
    private var profileHeader: some View {
        VStack(spacing: 16) {
            // 头像
            ZStack(alignment: .bottomTrailing) {
                Image(systemName: store.currentUser?.avatar ?? "person.circle.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(.white)
                    .frame(width: 90, height: 90)
                    .background(Color.folkPrimary, in: Circle())
                    .shadow(color: Color.folkPrimary.opacity(0.3), radius: 8, y: 4)
                
                if store.currentUser?.isVerified == true {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.title3)
                        .foregroundStyle(.white)
                        .padding(4)
                        .background(.blue, in: Circle())
                }
            }
            
            VStack(spacing: 6) {
                Text(store.currentUser?.name ?? "用户")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.folkDark)
                
                if let artisan = store.currentUser {
                    ArtisanBadge(artisan: artisan, size: 16)
                    
                    Text("\(artisan.specialty) · \(artisan.region)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            
            // 编辑按钮
            Button {
                // 编辑资料
            } label: {
                Text("编辑资料")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 8)
                    .background(Color.folkPrimary.opacity(0.1), in: Capsule())
                    .foregroundStyle(Color.folkPrimary)
            }
        }
        .padding(.top, 10)
    }
    
    // MARK: - 统计数据
    private var statsRow: some View {
        HStack(spacing: 0) {
            if let artisan = store.currentUser {
                ProfileStatItem(value: "\(artisan.workCount)", label: "作品")
                Divider().frame(height: 30)
                ProfileStatItem(value: "\(artisan.followerCount)", label: "关注")
                Divider().frame(height: 30)
                ProfileStatItem(value: "\(artisan.yearsOfExperience)年", label: "从艺")
            }
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
    
    // MARK: - 认证卡片
    private var certificationCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("传承人认证", systemImage: "checkmark.seal.fill")
                    .font(.headline)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                if store.currentUser?.isVerified == true {
                    Text("已认证")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(.green)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.green.opacity(0.1), in: Capsule())
                }
            }
            
            if let artisan = store.currentUser {
                HStack(spacing: 12) {
                    Image(systemName: artisan.level.iconName)
                        .font(.title2)
                        .foregroundStyle(Color.fromName(artisan.level.badgeColor))
                        .frame(width: 48, height: 48)
                        .background(Color.fromName(artisan.level.badgeColor).opacity(0.12), in: Circle())
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(artisan.level.rawValue)非遗传承人")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("认证编号: FOLK-\(artisan.id.suffix(6).uppercased())")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            
            Divider()
            
            Button {
                // 申请认证
            } label: {
                HStack {
                    Text("查看认证详情")
                        .font(.subheadline)
                        .foregroundStyle(Color.folkPrimary)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(Color.folkPrimary)
                }
            }
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
    
    // MARK: - v2.0: 成就徽章
    private var achievementBadgesCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("成就徽章", systemImage: "rosette")
                    .font(.headline)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                Button("查看全部") {}
                    .font(.caption)
                    .foregroundStyle(Color.folkAccent)
            }
            
            // Mock徽章数据
            let badges = [
                ("首次创作", "paintbrush.pointed.fill", Color.folkAccent),
                ("AI助手", "sparkles", Color.folkPrimary),
                ("文化传承", "book.fill", Color.folkSecondary)
            ]
            
            HStack(spacing: 16) {
                ForEach(badges, id: \.0) { badge in
                    VStack(spacing: 6) {
                        Image(systemName: badge.1)
                            .font(.title2)
                            .foregroundStyle(.white)
                            .frame(width: 48, height: 48)
                            .background(badge.2, in: Circle())
                            .shadow(color: badge.2.opacity(0.3), radius: 4, y: 2)
                        
                        Text(badge.0)
                            .font(.caption2)
                            .foregroundStyle(Color.folkDark)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
    
    // MARK: - v2.0: AI创作历史
    private var aiCreationHistoryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("AI创作历史", systemImage: "clock.arrow.circlepath")
                    .font(.headline)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                if !store.creationSnapshots.isEmpty {
                    Text("共\(store.creationSnapshots.count)次")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            if store.creationSnapshots.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "wand.and.stars")
                        .font(.system(size: 32))
                        .foregroundStyle(.tertiary)
                    Text("还没有AI创作记录")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("在工作台使用AI功能，创作历史将自动保存")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
            } else {
                VStack(spacing: 8) {
                    ForEach(store.creationSnapshots.prefix(3)) { snapshot in
                        HStack(spacing: 12) {
                            Image(systemName: snapshot.trigger.iconName)
                                .font(.body)
                                .foregroundStyle(Color.folkAccent)
                                .frame(width: 32, height: 32)
                                .background(Color.folkAccent.opacity(0.1), in: Circle())
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(snapshot.trigger.rawValue)
                                    .font(.subheadline)
                                    .foregroundStyle(Color.folkDark)
                                
                                if let suggestion = snapshot.aiSuggestion {
                                    Text(suggestion)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(1)
                                }
                            }
                            
                            Spacer()
                            
                            Text(snapshot.timeText)
                                .font(.caption2)
                                .foregroundStyle(.tertiary)
                        }
                        
                        if snapshot.id != store.creationSnapshots.prefix(3).last?.id {
                            Divider()
                        }
                    }
                }
            }
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
    
    // MARK: - 功能菜单
    private var menuSection: some View {
        VStack(spacing: 0) {
            MenuRow(icon: "square.grid.2x2.fill", title: "我的素材库", color: Color.folkAccent)
            MenuRow(icon: "heart.fill", title: "我的收藏", color: .pink)
            MenuRow(icon: "clock.arrow.circlepath", title: "创作历史", color: .orange)
            MenuRow(icon: "graduationcap.fill", title: "传习课程", color: .green)
            MenuRow(icon: "bell.badge.fill", title: "消息通知", color: Color.folkPrimary)
            MenuRow(icon: "questionmark.circle.fill", title: "帮助中心", color: .secondary)
        }
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
    
    // MARK: - 我的内容
    private var myContentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Picker("", selection: $selectedTab) {
                Text("我的作品").tag(0)
                Text("发起的任务").tag(1)
                Text("参与的共创").tag(2)
            }
            .pickerStyle(.segmented)
            
            // 内容列表
            if selectedTab == 0 {
                if store.works.isEmpty {
                    emptyContent(icon: "photo.art.frame", text: "还没有作品", hint: "上传你的非遗作品或共创设计")
                } else {
                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                        ForEach(store.works.prefix(4)) { work in
                            NavigationLink(value: work) {
                                WorkCard(work: work)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            } else if selectedTab == 1 {
                let myTasks = store.tasks.filter { $0.artisan.id == store.currentUser?.id }
                if myTasks.isEmpty {
                    emptyContent(icon: "megaphone", text: "还没有发布任务", hint: "发布一个共创任务，邀请设计师参与")
                } else {
                    ForEach(myTasks) { task in
                        NavigationLink(value: task) {
                            TaskCard(task: task)
                        }
                        .buttonStyle(.plain)
                    }
                }
            } else {
                emptyContent(icon: "person.2.fill", text: "还没有参与共创", hint: "浏览任务墙，认领感兴趣的共创任务")
            }
        }
    }
    
    private func emptyContent(icon: String, text: String, hint: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundStyle(.tertiary)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(hint)
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

/// 个人中心统计项
struct ProfileStatItem: View {
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.headline)
                .foregroundStyle(Color.folkDark)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

/// 菜单行
struct MenuRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        Button {
            // action
        } label: {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.body)
                    .foregroundStyle(color)
                    .frame(width: 32, height: 32)
                    .background(color.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
                
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
        }
        .buttonStyle(.plain)
        
        Divider().padding(.leading, 56)
    }
}

#Preview {
    ProfileView()
        .environment(AppStore())
}
