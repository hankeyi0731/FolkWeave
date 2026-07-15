import SwiftUI

struct WorksWallView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedCategory: HeritageCategory? = nil
    @State private var sortOrder: SortOrder = .latest
    @State private var searchText = ""
    
    enum SortOrder: String, CaseIterable {
        case latest = "最新"
        case popular = "最热"
        case recommended = "推荐"
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 搜索 + 筛选
                filterSection
                
                // 作品网格
                ScrollView {
                    LazyVGrid(
                        columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)],
                        spacing: 12
                    ) {
                        ForEach(filteredWorks) { work in
                            NavigationLink(value: work) {
                                WorkCard(work: work)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    .padding(.bottom, 20)
                    
                    if filteredWorks.isEmpty {
                        emptyState
                    }
                }
            }
            .background(Color.folkBackground)
            .navigationTitle("共创作品墙")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: CoCreationWork.self) { work in
                WorkDetailView(work: work)
            }
        }
    }
    
    private var filteredWorks: [CoCreationWork] {
        var result = store.works
        if let category = selectedCategory {
            result = result.filter { $0.category.id == category.id }
        }
        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.artisan.name.localizedCaseInsensitiveContains(searchText) ||
                $0.designer.name.localizedCaseInsensitiveContains(searchText)
            }
        }
        switch sortOrder {
        case .latest:
            result = result.sorted { $0.createdAt > $1.createdAt }
        case .popular:
            result = result.sorted { $0.likeCount > $1.likeCount }
        case .recommended:
            result = result.sorted { $0.isApproved && !$1.isApproved || $0.viewCount > $1.viewCount }
        }
        return result
    }
    
    // MARK: - 筛选
    private var filterSection: some View {
        VStack(spacing: 8) {
            // 搜索
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("搜索作品、传承人、设计师...", text: $searchText)
                    .font(.subheadline)
                if !searchText.isEmpty {
                    Button { searchText = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(10)
            .background(.white, in: RoundedRectangle(cornerRadius: 10))
            
            // 排序 + 分类
            HStack {
                // 排序
                Picker("排序", selection: $sortOrder) {
                    ForEach(SortOrder.allCases, id: \.rawValue) { order in
                        Text(order.rawValue).tag(order)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 180)
                
                Spacer()
                
                // 类别筛选
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        FilterChip(title: "全部", isSelected: selectedCategory == nil) {
                            selectedCategory = nil
                        }
                        
                        ForEach(HeritageCategory.all.prefix(5)) { category in
                            FilterChip(
                                title: category.name,
                                isSelected: selectedCategory == category,
                                color: Color.fromName(category.color)
                            ) {
                                selectedCategory = (selectedCategory == category) ? nil : category
                            }
                        }
                    }
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(.white.opacity(0.9))
    }
    
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "photo.on.rectangle.angled")
                .font(.system(size: 48))
                .foregroundStyle(.tertiary)
            Text("暂无匹配作品")
                .font(.headline)
                .foregroundStyle(.secondary)
        }
        .padding(.top, 60)
    }
}

#Preview {
    WorksWallView()
        .environment(AppStore())
}
