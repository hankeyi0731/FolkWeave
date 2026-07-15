import SwiftUI

struct HomeView: View {
    @Environment(AppStore.self) private var store
    @State private var localSearchText = ""
    @State private var selectedCategory: HeritageCategory? = nil
    @State private var showAllTasks = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: FolkTheme.sectionSpacing) {
                    // v2.0: 情绪入口卡片（位于搜索栏上方）
                    MoodEntryCard()
                    
                    // 搜索栏
                    searchBar
                    
                    // 非遗分类
                    categorySection
                    
                    // 热门共创任务
                    featuredTasksSection
                    
                    // 精选共创作品
                    featuredWorksSection
                    
                    // 平台数据
                    statsSection
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .background(Color.folkBackground)
            .navigationTitle("故纸新语")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // 通知
                    } label: {
                        Image(systemName: "bell")
                            .foregroundStyle(Color.folkDark)
                    }
                }
            }
            .navigationDestination(for: CoCreationTask.self) { task in
                TaskDetailView(task: task)
            }
            .navigationDestination(for: CoCreationWork.self) { work in
                WorkDetailView(work: work)
            }
            .navigationDestination(for: HeritageCategory.self) { category in
                CategoryDetailView(category: category)
            }
        }
    }
    
    // MARK: - 搜索栏
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            
            TextField("搜索非遗纹样、共创任务...", text: $localSearchText)
                .textFieldStyle(.plain)
                .font(.subheadline)
            
            if !localSearchText.isEmpty {
                Button {
                    localSearchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: 10))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
    
    // MARK: - 分类区域
    private var categorySection: some View {
        VStack(spacing: 12) {
            SectionHeader(title: "非遗分类") {
                // 查看全部分类
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(store.categories) { category in
                        Button {
                            selectedCategory = category
                        } label: {
                            CategoryCard(category: category)
                        }
                        .buttonStyle(.plain)
                        .frame(width: 80)
                    }
                }
            }
        }
    }
    
    // MARK: - 热门任务
    private var featuredTasksSection: some View {
        VStack(spacing: 12) {
            SectionHeader(title: "热门共创") {
                showAllTasks = true
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(store.featuredTasks) { task in
                        NavigationLink(value: task) {
                            FeaturedTaskCard(task: task)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
    
    // MARK: - 精选作品
    private var featuredWorksSection: some View {
        VStack(spacing: 12) {
            SectionHeader(title: "共创佳作")
            
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                ForEach(store.works.prefix(4)) { work in
                    NavigationLink(value: work) {
                        WorkCard(work: work)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    // MARK: - 平台数据
    private var statsSection: some View {
        VStack(spacing: 16) {
            Text("让非遗在共创中焕发新生")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            HStack(spacing: 24) {
                StatItem(value: "\(store.artisans.count)", label: "认证传承人")
                StatItem(value: "\(store.tasks.count)", label: "共创任务")
                StatItem(value: "\(store.works.count)", label: "共创作品")
                StatItem(value: "\(store.materialPacks.count)", label: "素材包")
            }
            .padding()
            .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
            .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
        }
    }
}

/// 推荐任务卡片（横向大卡片）
struct FeaturedTaskCard: View {
    let task: CoCreationTask
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 头部装饰
            HStack {
                Image(systemName: task.category.icon)
                    .font(.title2)
                    .foregroundStyle(Color.fromName(task.category.color))
                
                Spacer()
                
                StatusBadge(status: task.status)
            }
            
            Text(task.title)
                .font(.headline)
                .foregroundStyle(Color.folkDark)
                .lineLimit(2)
            
            Text(task.description)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            Divider()
            
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: task.artisan.avatar)
                        .font(.caption)
                        .foregroundStyle(Color.folkPrimary)
                    Text(task.artisan.name)
                        .font(.caption)
                        .fontWeight(.medium)
                }
                
                Spacer()
                
                Label("\(task.submissionCount)份方案", systemImage: "doc.text")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            
            if task.status == .open {
                HStack {
                    Image(systemName: "clock")
                        .font(.caption2)
                        .foregroundStyle(.orange)
                    Text("剩余\(task.daysRemaining)天")
                        .font(.caption2)
                        .foregroundStyle(.orange)
                }
            }
        }
        .padding(FolkTheme.cardPadding)
        .frame(width: 280)
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
    }
}

/// 统计项
struct StatItem: View {
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color.folkPrimary)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    HomeView()
        .environment(AppStore())
}
