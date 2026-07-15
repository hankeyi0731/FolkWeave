import Foundation
import SwiftUI

class NetworkClient {
    static let shared = NetworkClient()
    
    private init() {}
    
    /// 获取任务列表（Mock实现）
    func fetchTasks() async throws -> [CoCreationTask] {
        try await delay(0.8)
        return MockData.tasks
    }
    
    /// 获取单个任务详情（Mock实现）
    func fetchTaskDetail(taskID: String) async throws -> CoCreationTask {
        try await delay(0.5)
        return MockData.tasks.first { $0.id == taskID } ?? MockData.tasks[0]
    }
    
    /// 获取用户认领记录（Mock实现）
    func fetchClaims(designerID: String) async throws -> [TaskClaim] {
        try await delay(0.5)
        return []
    }
    
    /// 认领任务（Mock实现）
    func claimTask(taskID: String, designerID: String) async throws -> TaskClaim {
        try await delay(1.0)
        return TaskClaim(
            id: UUID().uuidString,
            taskID: taskID,
            designerID: designerID,
            status: .pending,
            claimedAt: Date(),
            acceptedAt: nil,
            rejectedAt: nil,
            rejectionReason: nil
        )
    }
    
    /// 提交方案（Mock实现）
    func submitWork(taskID: String, title: String, description: String, imageData: Data?) async throws -> CoCreationWork {
        try await delay(1.0)
        guard let task = MockData.tasks.first(where: { $0.id == taskID }) else {
            throw NetworkError.taskNotFound
        }
        return CoCreationWork(
            id: UUID().uuidString,
            title: title,
            description: description,
            coverImage: "photo.art.frame",
            galleryImages: ["photo.art.frame"],
            category: task.category,
            task: task,
            artisan: task.artisan,
            designer: Designer(id: "current", name: "我", avatar: "person.circle.fill", specialty: "设计", workCount: 1, likeCount: 0),
            creationChain: [],
            likeCount: 0,
            viewCount: 0,
            createdAt: Date(),
            isApproved: false
        )
    }
    
    /// 评审方案（Mock实现）
    func reviewWork(workID: String, status: ReviewStatus, feedback: String?) async throws -> CoCreationWork {
        try await delay(0.8)
        guard let work = MockData.works.first else {
            throw NetworkError.workNotFound
        }
        return work
    }
    
    /// AI提取纹样（Mock实现）
    func extractPattern(imageData: Data) async throws -> AIExtractedPattern {
        try await delay(2.0)
        return AIExtractedPattern(
            sourceImageURL: "uploaded",
            svgData: Data(),
            colorPalette: [
                PatternColor(hex: "#8B2500", pantoneCode: "PMS 1815 C", role: "主色", proportion: 0.45),
                PatternColor(hex: "#D4AF37", pantoneCode: "PMS 872 C", role: "辅色", proportion: 0.30),
                PatternColor(hex: "#2F4F4F", pantoneCode: "PMS 5545 C", role: "点缀", proportion: 0.15)
            ],
            structureTag: .symmetric,
            applicableScenes: ["服饰", "家居", "文创"],
            confidence: 0.87,
            createdAt: Date()
        )
    }
    
    /// AI风格迁移（Mock实现）
    func styleTransfer(imageData: Data, styleType: String) async throws -> String {
        try await delay(2.0)
        return "风格迁移完成，已将\(styleType)风格应用到图片"
    }
    
    /// AI配色建议（Mock实现）
    func generateColorPalette(imageData: Data) async throws -> [PatternColor] {
        try await delay(1.0)
        return [
            PatternColor(hex: "#8B2500", pantoneCode: "PMS 1815 C", role: "主色", proportion: 0.5),
            PatternColor(hex: "#D4AF37", pantoneCode: "PMS 872 C", role: "辅色", proportion: 0.3),
            PatternColor(hex: "#F5F5DC", pantoneCode: "PMS 7527 C", role: "底色", proportion: 0.2)
        ]
    }
    
    /// AI纹样解析（Mock实现）
    func analyzePattern(imageData: Data) async throws -> String {
        try await delay(1.2)
        return """
        该纹样属于传统刺绣类别。
        传统寓意：吉祥如意
        适用场景：服饰、家居装饰
        历史渊源：可追溯至清代
        """
    }
    
    private func delay(_ seconds: Double) async throws {
        try await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
    }
}

enum NetworkError: Error, LocalizedError {
    case taskNotFound
    case workNotFound
    case networkError
    case unauthorized
    
    var errorDescription: String? {
        switch self {
        case .taskNotFound: return "任务不存在"
        case .workNotFound: return "作品不存在"
        case .networkError: return "网络错误"
        case .unauthorized: return "未授权"
        }
    }
}

enum ReviewStatus: String, Codable {
    case approved = "通过"
    case rejected = "退回修改"
}

enum ClaimStatus: String, Codable, CaseIterable, Identifiable {
    case pending = "待审核"
    case accepted = "已认领"
    case rejected = "已拒绝"
    
    var id: String { rawValue }
    
    var color: Color {
        switch self {
        case .pending: return .orange
        case .accepted: return .green
        case .rejected: return .red
        }
    }
}