import Foundation

/// 创作链节点 —— 记录作品从原始非遗到最终成品的完整溯源
struct CreationChainNode: Identifiable, Hashable {
    let id: String
    let title: String
    let contributorName: String
    let contributorRole: String   // "传承人" / "设计师" / "AI辅助"
    let description: String
    let timestamp: Date
}

/// 共创作品
struct CoCreationWork: Identifiable, Hashable {
    let id: String
    let title: String
    let description: String
    let coverImage: String        // 封面图
    let galleryImages: [String]   // 展示图
    let category: HeritageCategory
    let task: CoCreationTask?     // 关联任务
    let artisan: Artisan          // 原始传承人
    let designer: Designer        // 设计师
    let creationChain: [CreationChainNode] // 创作链
    let likeCount: Int
    let viewCount: Int
    let createdAt: Date
    let isApproved: Bool          // 传承人是否认可
    
    static func == (lhs: CoCreationWork, rhs: CoCreationWork) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

/// 设计师/创作者
struct Designer: Identifiable, Hashable {
    let id: String
    let name: String
    let avatar: String
    let specialty: String
    let workCount: Int
    let likeCount: Int
    
    static func == (lhs: Designer, rhs: Designer) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
