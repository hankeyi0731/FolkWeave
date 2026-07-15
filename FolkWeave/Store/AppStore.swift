import SwiftUI

@Observable
class AppStore {
    // MARK: - 数据
    var categories: [HeritageCategory] = HeritageCategory.all
    var artisans: [Artisan] = MockData.artisans
    var tasks: [CoCreationTask] = MockData.tasks
    var works: [CoCreationWork] = MockData.works
    var materialPacks: [MaterialPack] = MockData.materialPacks
    
    // MARK: - v2.0 新增数据
    var extractedPatterns: [AIExtractedPattern] = []              // AI提取的纹样
    var moodMatches: [MoodHeritageMatch] = []                     // 情绪匹配结果
    var knowledgeGraph: KnowledgeGraph = MockData.knowledgeGraph  // 知识图谱
    var creationSnapshots: [CreationSnapshot] = []                // 创作快照历史
    var claims: [TaskClaim] = []                                  // 任务认领记录
    
    // MARK: - v2.0 状态
    var isExtractingPattern: Bool = false                         // 是否正在提取纹样
    var currentMoodMatch: MoodHeritageMatch? = nil                // 当前情绪匹配结果
    var selectedMood: MoodType? = nil                             // 用户选择的情绪
    
    // MARK: - 当前用户
    var currentUser: Artisan? = MockData.artisans.first
    var isLoggedIn: Bool = true
    
    // MARK: - 筛选
    var selectedCategory: HeritageCategory? = nil
    var selectedTaskStatus: TaskStatus? = nil
    var searchText: String = ""
    
    // MARK: - 计算属性
    var featuredTasks: [CoCreationTask] {
        tasks.filter { $0.isFeatured && $0.status == .open }
    }
    
    var openTasks: [CoCreationTask] {
        tasks.filter { $0.status == .open }
    }
    
    var filteredTasks: [CoCreationTask] {
        var result = tasks
        if let category = selectedCategory {
            result = result.filter { $0.category.id == category.id }
        }
        if let status = selectedTaskStatus {
            result = result.filter { $0.status == status }
        }
        if !searchText.isEmpty {
            result = result.filter { 
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        return result
    }
    
    var filteredWorks: [CoCreationWork] {
        var result = works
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
    
    // MARK: - 操作
    func submitWork(for task: CoCreationTask, title: String, description: String) {
        let newWork = CoCreationWork(
            id: UUID().uuidString,
            title: title,
            description: description,
            coverImage: "photo.art.frame",
            galleryImages: ["photo.art.frame"],
            category: task.category,
            task: task,
            artisan: task.artisan,
            designer: Designer(id: "current", name: currentUser?.name ?? "我", avatar: "person.circle.fill", specialty: "设计", workCount: 1, likeCount: 0),
            creationChain: [
                CreationChainNode(id: "1", title: "原始作品", contributorName: task.artisan.name, contributorRole: "传承人", description: "提供非遗原始作品", timestamp: task.createdAt),
                CreationChainNode(id: "2", title: title, contributorName: currentUser?.name ?? "我", contributorRole: "设计师", description: description, timestamp: Date())
            ],
            likeCount: 0,
            viewCount: 0,
            createdAt: Date(),
            isApproved: false
        )
        works.insert(newWork, at: 0)
    }
    
    func publishTask(title: String, description: String, category: HeritageCategory, requirements: String) {
        guard let artisan = currentUser else { return }
        let newTask = CoCreationTask(
            id: UUID().uuidString,
            title: title,
            description: description,
            category: category,
            artisan: artisan,
            status: .open,
            deadline: Calendar.current.date(byAdding: .day, value: 30, to: Date())!,
            submissionCount: 0,
            maxSubmissions: nil,
            requirements: requirements,
            referenceImages: [],
            materialPackID: nil,
            rewardDescription: nil,
            createdAt: Date(),
            isFeatured: false,
            viewCount: 0
        )
        tasks.insert(newTask, at: 0)
    }
    
    // MARK: - v2.0 操作
    
    /// 根据情绪匹配非遗纹样（Mock实现）
    func matchMoodToPattern(_ mood: MoodType) {
        selectedMood = mood
        let match = MoodHeritageMatch.matchForMood(mood)
        currentMoodMatch = match
        moodMatches.append(match)
    }
    
    /// AI提取纹样（Mock实现，模拟异步过程）
    func extractPatternFromImage(imageURL: String, category: HeritageCategory) {
        isExtractingPattern = true
        
        // 模拟AI处理延迟
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            let mockPattern = AIExtractedPattern(
                sourceImageURL: imageURL,
                svgData: Data(), // Mock SVG数据
                colorPalette: [
                    PatternColor(hex: "#8B2500", pantoneCode: "PMS 1815 C", role: "主色", proportion: 0.45),
                    PatternColor(hex: "#D4AF37", pantoneCode: "PMS 872 C", role: "辅色", proportion: 0.30),
                    PatternColor(hex: "#2F4F4F", pantoneCode: "PMS 5545 C", role: "点缀", proportion: 0.15),
                    PatternColor(hex: "#F5F5DC", pantoneCode: "PMS 7527 C", role: "点缀", proportion: 0.10)
                ],
                structureTag: category.id == "embroidery" ? .symmetric : .continuous,
                applicableScenes: ["服饰", "家居", "文创", "包装"],
                confidence: 0.85,
                createdAt: Date()
            )
            
            self.extractedPatterns.append(mockPattern)
            self.isExtractingPattern = false
        }
    }
    
    /// 保存创作快照
    func saveCreationSnapshot(trigger: SnapshotTrigger, aiSuggestion: String? = nil) {
        let snapshot = CreationSnapshot(
            parameterState: DesignParameters(),
            trigger: trigger,
            aiSuggestion: aiSuggestion
        )
        creationSnapshots.insert(snapshot, at: 0)
        
        // 限制快照数量，保留最近50个
        if creationSnapshots.count > 50 {
            creationSnapshots = Array(creationSnapshots.prefix(50))
        }
    }
    
    /// 获取推荐任务（AI推荐排序）
    var recommendedTasks: [CoCreationTask] {
        // Mock推荐逻辑：优先展示featured任务，然后按截止日期排序
        return tasks
            .filter { $0.status == .open }
            .sorted { task1, task2 in
                if task1.isFeatured != task2.isFeatured {
                    return task1.isFeatured && !task2.isFeatured
                }
                return task1.deadline < task2.deadline
            }
    }
    
    /// 获取纹样的知识图谱关联节点
    func relatedKnowledgeNodes(for patternName: String) -> [KnowledgeNode] {
        // Mock实现：返回与纹样相关的节点
        return knowledgeGraph.nodes.filter { node in
            node.title.contains(patternName) || 
            node.subtitle.contains(patternName) ||
            (node.description?.contains(patternName) ?? false)
        }
    }
    
    /// 获取AI建议（Mock实现）
    func getAIAdvice(for material: MaterialItem) -> String {
        let advices = [
            "这个纹样适合密集排列，建议尝试平铺布局",
            "建议使用原始配色方案，更能体现传统韵味",
            "这个纹样适合用于丝巾和服饰设计",
            "可以尝试将纹样旋转45度，创造现代感",
            "建议搭配简约的底色，突出纹样细节"
        ]
        return advices.randomElement() ?? "继续创作，发挥你的想象力！"
    }
    
    // MARK: - 任务认领相关
    
    /// 认领任务
    func claimTask(taskID: String) async throws {
        guard let designerID = currentUser?.id else {
            throw NetworkError.unauthorized
        }
        
        let claim = try await NetworkClient.shared.claimTask(taskID: taskID, designerID: designerID)
        claims.insert(claim, at: 0)
        
        if let taskIndex = tasks.firstIndex(where: { $0.id == taskID }) {
            tasks[taskIndex] = tasks[taskIndex].updatedSubmissionCount(tasks[taskIndex].submissionCount + 1)
        }
    }
    
    /// 获取用户对某任务的认领状态
    func claimStatus(for taskID: String) -> ClaimStatus? {
        guard let designerID = currentUser?.id else { return nil }
        return claims.first { $0.taskID == taskID && $0.designerID == designerID }?.status
    }
    
    /// 是否已认领某任务
    func hasClaimed(taskID: String) -> Bool {
        guard let designerID = currentUser?.id else { return false }
        return claims.contains { $0.taskID == taskID && $0.designerID == designerID && $0.status != .rejected }
    }
    
    // MARK: - 方案提交相关
    
    /// 提交方案（增强版）
    func submitWorkEnhanced(taskID: String, title: String, description: String) async throws {
        let work = try await NetworkClient.shared.submitWork(taskID: taskID, title: title, description: description, imageData: nil)
        works.insert(work, at: 0)
        
        if let taskIndex = tasks.firstIndex(where: { $0.id == taskID }) {
            tasks[taskIndex] = tasks[taskIndex].updatedSubmissionCount(tasks[taskIndex].submissionCount + 1)
        }
    }
}
