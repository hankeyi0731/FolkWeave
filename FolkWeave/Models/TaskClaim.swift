import Foundation
import SwiftUI

struct TaskClaim: Identifiable, Codable, Hashable {
    let id: String
    let taskID: String
    let designerID: String
    let status: ClaimStatus
    let claimedAt: Date
    let acceptedAt: Date?
    let rejectedAt: Date?
    let rejectionReason: String?
    
    init(
        id: String = UUID().uuidString,
        taskID: String,
        designerID: String,
        status: ClaimStatus,
        claimedAt: Date = Date(),
        acceptedAt: Date? = nil,
        rejectedAt: Date? = nil,
        rejectionReason: String? = nil
    ) {
        self.id = id
        self.taskID = taskID
        self.designerID = designerID
        self.status = status
        self.claimedAt = claimedAt
        self.acceptedAt = acceptedAt
        self.rejectedAt = rejectedAt
        self.rejectionReason = rejectionReason
    }
    
    var statusText: String {
        status.rawValue
    }
    
    var statusColor: Color {
        status.color
    }
}