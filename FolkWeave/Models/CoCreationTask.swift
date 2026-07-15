import Foundation

/// 共创任务状态
enum TaskStatus: String, CaseIterable {
    case open = "招募中"
    case inProgress = "进行中"
    case reviewing = "评审中"
    case completed = "已完成"
    case cancelled = "已取消"
    
    var color: String {
        switch self {
        case .open: return "StatusGreen"
        case .inProgress: return "StatusBlue"
        case .reviewing: return "StatusOrange"
        case .completed: return "StatusGray"
        case .cancelled: return "StatusRed"
        }
    }
    
    var iconName: String {
        switch self {
        case .open: return "megaphone.fill"
        case .inProgress: return "hammer.fill"
        case .reviewing: return "eye.fill"
        case .completed: return "checkmark.circle.fill"
        case .cancelled: return "xmark.circle.fill"
        }
    }
}

/// 共创任务
struct CoCreationTask: Identifiable, Hashable {
    let id: String
    let title: String
    let description: String
    let category: HeritageCategory
    let artisan: Artisan
    let status: TaskStatus
    let deadline: Date
    let submissionCount: Int      // 已提交方案数
    let maxSubmissions: Int?      // 最大方案数（nil 表示不限）
    let requirements: String      // 设计需求说明
    let referenceImages: [String] // 参考图片
    let materialPackID: String?   // 关联素材包
    let rewardDescription: String? // 奖励说明
    let createdAt: Date
    let isFeatured: Bool          // 是否推荐
    let viewCount: Int
    
    static func == (lhs: CoCreationTask, rhs: CoCreationTask) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    var deadlineText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy/MM/dd"
        return formatter.string(from: deadline)
    }
    
    var daysRemaining: Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: Date(), to: deadline)
        return max(0, components.day ?? 0)
    }
    
    func updatedSubmissionCount(_ count: Int) -> CoCreationTask {
        CoCreationTask(
            id: id,
            title: title,
            description: description,
            category: category,
            artisan: artisan,
            status: status,
            deadline: deadline,
            submissionCount: count,
            maxSubmissions: maxSubmissions,
            requirements: requirements,
            referenceImages: referenceImages,
            materialPackID: materialPackID,
            rewardDescription: rewardDescription,
            createdAt: createdAt,
            isFeatured: isFeatured,
            viewCount: viewCount
        )
    }
}
