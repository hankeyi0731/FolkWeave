import Foundation

/// 传承人认证级别
enum ArtisanLevel: String, Codable, CaseIterable {
    case national = "国家级"
    case provincial = "省级"
    case municipal = "市级"
    case district = "区县级"
    case uncertified = "未认证"
    
    var badgeColor: String {
        switch self {
        case .national: return "GoldBadge"
        case .provincial: return "SilverBadge"
        case .municipal: return "BronzeBadge"
        case .district: return "CopperBadge"
        case .uncertified: return "Gray"
        }
    }
    
    var iconName: String {
        switch self {
        case .national: return "star.circle.fill"
        case .provincial: return "star.circle"
        case .municipal: return "checkmark.seal.fill"
        case .district: return "checkmark.seal"
        case .uncertified: return "person.circle"
        }
    }
}

/// 非遗传承人
struct Artisan: Identifiable, Hashable {
    let id: String
    let name: String
    let avatar: String          // SF Symbol 或图片名
    let level: ArtisanLevel
    let specialty: String       // 专长领域
    let region: String          // 地区
    let bio: String             // 简介
    let yearsOfExperience: Int  // 从业年限
    let workCount: Int          // 上传作品数
    let followerCount: Int      // 关注人数
    let isVerified: Bool        // 是否已认证
    
    static func == (lhs: Artisan, rhs: Artisan) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
