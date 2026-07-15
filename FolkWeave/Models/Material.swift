import Foundation

/// 素材类型
enum MaterialType: String, CaseIterable {
    case pattern = "纹样"
    case colorPalette = "配色"
    case element = "元素"
    case texture = "肌理"
    case template = "模板"
    
    var iconName: String {
        switch self {
        case .pattern: return "square.on.square.intersection.dashed"
        case .colorPalette: return "paintpalette.fill"
        case .element: return "puzzlepiece.extension.fill"
        case .texture: return "rectangle.checkered"
        case .template: return "doc.richtext"
        }
    }
}

/// 非遗纹样素材
struct MaterialItem: Identifiable, Hashable {
    let id: String
    let name: String
    let type: MaterialType
    let preview: String          // 预览图
    let category: HeritageCategory
    let sourceArtisan: Artisan?
    let tags: [String]
    let downloadCount: Int
    let isVector: Bool           // 是否为矢量素材
    
    static func == (lhs: MaterialItem, rhs: MaterialItem) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

/// 素材包 —— 由AI从传承人作品中提取
struct MaterialPack: Identifiable, Hashable {
    let id: String
    let name: String
    let description: String
    let sourceWork: String       // 原始作品名称
    let artisan: Artisan
    let materials: [MaterialItem]
    let createdAt: Date
    let downloadCount: Int
    
    static func == (lhs: MaterialPack, rhs: MaterialPack) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
