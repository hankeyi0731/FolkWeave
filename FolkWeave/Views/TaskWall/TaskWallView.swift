import SwiftUI

struct TaskWallView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedStatus: TaskStatus? = nil
    @State private var selectedCategory: HeritageCategory? = nil
    @State private var searchText = ""
    @State private var showPublishSheet = false
    @State private var showAIRecommendation = false // v2.0: 是否显示AI推荐
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 筛选栏
                filterBar
                
                // 任务列表
                ScrollView {
                    LazyVStack(spacing: 12) {
                        // v2.0: AI推荐排序入口
                        aiRecommendationHeader
                        
                        // v2.0: AI推荐任务列表（展开时显示）
                        if showAIRecommendation {
                            Section {
                                ForEach(store.recommendedTasks.prefix(3)) { task in
                                    NavigationLink(value: task) {
                                        TaskCard(task: task)
                                    }
                                    .buttonStyle(.plain)
                                }
                            } header: {
                                HStack {
                                    Label("AI推荐", systemImage: "sparkles")
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(Color.folkAccent)
                                    Spacer()
                                }
                                .padding(.top, 4)
                            }
                        }
                        
                        // 常规任务列表
                        ForEach(filteredTasks) { task in
                            NavigationLink(value: task) {
                                TaskCard(task: task)
                            }
                            .buttonStyle(.plain)
                        }
                        
                        if filteredTasks.isEmpty {
                            emptyState
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    .padding(.bottom, 20)
                }
            }
            .background(Color.folkBackground)
            .navigationTitle("共创任务墙")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showPublishSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundStyle(Color.folkPrimary)
                    }
                }
            }
            .navigationDestination(for: CoCreationTask.self) { task in
                TaskDetailView(task: task)
            }
            .sheet(isPresented: $showPublishSheet) {
                PublishTaskSheet()
            }
        }
    }
    
    private var filteredTasks: [CoCreationTask] {
        var result = store.tasks
        if let status = selectedStatus {
            result = result.filter { $0.status == status }
        }
        if let category = selectedCategory {
            result = result.filter { $0.category.id == category.id }
        }
        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        return result
    }
    
    // MARK: - 筛选栏
    private var filterBar: some View {
        VStack(spacing: 8) {
            // 搜索
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("搜索任务...", text: $searchText)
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
            
            // 状态筛选
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(title: "全部", isSelected: selectedStatus == nil) {
                        selectedStatus = nil
                    }
                    
                    ForEach(TaskStatus.allCases, id: \.rawValue) { status in
                        FilterChip(
                            title: status.rawValue,
                            icon: status.iconName,
                            isSelected: selectedStatus == status,
                            color: Color.fromName(status.color)
                        ) {
                            selectedStatus = (selectedStatus == status) ? nil : status
                        }
                    }
                }
            }
            
            // 类别筛选
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(title: "全部分类", isSelected: selectedCategory == nil) {
                        selectedCategory = nil
                    }
                    
                    ForEach(HeritageCategory.all) { category in
                        FilterChip(
                            title: category.name,
                            icon: category.icon,
                            isSelected: selectedCategory == category,
                            color: Color.fromName(category.color)
                        ) {
                            selectedCategory = (selectedCategory == category) ? nil : category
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
            Image(systemName: "doc.text.magnifyingglass")
                .font(.system(size: 48))
                .foregroundStyle(.tertiary)
            Text("暂无匹配的任务")
                .font(.headline)
                .foregroundStyle(.secondary)
            Text("试试调整筛选条件")
                .font(.subheadline)
                .foregroundStyle(.tertiary)
        }
        .padding(.top, 60)
    }
    
    // MARK: - v2.0: AI推荐入口
    private var aiRecommendationHeader: some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                showAIRecommendation.toggle()
            }
        } label: {
            HStack {
                Image(systemName: "sparkles")
                    .font(.caption)
                    .foregroundStyle(Color.folkAccent)
                
                Text("适合你的任务")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                Text("AI推荐")
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.folkAccent, in: Capsule())
                
                Image(systemName: showAIRecommendation ? "chevron.up" : "chevron.down")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: FolkTheme.cornerRadius)
                    .fill(Color.folkAccent.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: FolkTheme.cornerRadius)
                    .stroke(Color.folkAccent.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

/// 筛选标签
struct FilterChip: View {
    let title: String
    var icon: String? = nil
    let isSelected: Bool
    var color: Color = Color.folkPrimary
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                if let icon {
                    Image(systemName: icon)
                        .font(.caption2)
                }
                Text(title)
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .foregroundStyle(isSelected ? .white : color)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                isSelected ? color : color.opacity(0.1),
                in: Capsule()
            )
        }
        .buttonStyle(.plain)
    }
}

/// 发布任务表单
struct PublishTaskSheet: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var description = ""
    @State private var selectedCategory: HeritageCategory = HeritageCategory.all[0]
    @State private var requirements = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("基本信息") {
                    TextField("任务标题", text: $title)
                    TextField("任务描述", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                    
                    Picker("非遗类别", selection: $selectedCategory) {
                        ForEach(HeritageCategory.all) { category in
                            Label(category.name, systemImage: category.icon).tag(category)
                        }
                    }
                }
                
                Section("设计需求") {
                    TextField("详细描述您对设计方案的要求...", text: $requirements, axis: .vertical)
                        .lineLimit(4...8)
                }
                
                Section {
                    Button {
                        store.publishTask(
                            title: title,
                            description: description,
                            category: selectedCategory,
                            requirements: requirements
                        )
                        dismiss()
                    } label: {
                        Text("发布共创任务")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(title.isEmpty || description.isEmpty || requirements.isEmpty)
                }
            }
            .navigationTitle("发布任务")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    TaskWallView()
        .environment(AppStore())
}
