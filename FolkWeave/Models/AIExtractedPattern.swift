import Foundation

// MARK: - AI提取的纹样结构类型
/// 定义纹样的组织结构分类，用于描述纹样的排列规律
enum PatternStructure: String, Codable, CaseIterable {
    case symmetric = "对称型"      // 左右或上下对称的纹样
    case continuous = "连续型"     // 重复连续的纹样
    case radial = "中心放射"       // 从中心向外放射的纹样
    case freeform = "自由型"       // 无固定规律的纹样
    case gridBased = "四方连续"   // 网格状重复的纹样
    
    // 获取纹样结构的图标名称
    var iconName: String {
        switch self {
        case .symmetric: return "rectangle.split.3x1"
        case .continuous: return "square.stack.3d.down.right"
        case .radial: return "sun.max.fill"
        case .freeform: return "scribble.variable"
        case .gridBased: return "square.grid.3x3.fill"
        }
    }
    
    // 获取纹样结构的描述说明
    var description: String {
        switch self {
        case .symmetric: return "纹样沿中轴线对称分布，常见于传统刺绣和剪纸"
        case .continuous: return "纹样单元重复排列，形成连续图案"
        case .radial: return "纹样从中心点向外放射展开"
        case .freeform: return "纹样自由分布，无固定规律"
        case .gridBased: return "纹样在水平和垂直方向重复"
        }
    }
}

// MARK: - 纹样配色方案中的单个颜色
/// 描述从非遗作品中提取的单个颜色信息，包括色值、角色和占比
struct PatternColor: Identifiable, Codable, Hashable {
    let id: String
    let hex: String              // 十六进制色值，如 "#FF5733"
    let pantoneCode: String?     // Pantone色号（可选），用于标准化色彩
    let role: String             // 颜色角色："主色"/"辅色"/"点缀"
    let proportion: Double       // 该颜色在纹样中的占比（0.0-1.0）
    
    // 初始化方法，提供默认值
    init(id: String = UUID().uuidString, hex: String, pantoneCode: String? = nil, role: String, proportion: Double) {
        self.id = id
        self.hex = hex
        self.pantoneCode = pantoneCode
        self.role = role
        self.proportion = proportion
    }
}

// MARK: - AI提取的非遗纹样
/// 从非遗作品照片中通过AI智能提取的纹样数据，包含矢量图、配色、结构等信息
struct AIExtractedPattern: Identifiable, Codable, Hashable {
    let id: String
    let sourceImageURL: String          // 原始非遗作品图片URL
    let svgData: Data                   // 提取的矢量纹样SVG数据
    let colorPalette: [PatternColor]    // 配色方案，包含3-6种颜色
    let structureTag: PatternStructure  // 纹样结构标签（对称型/连续型等）
    let applicableScenes: [String]      // 适用场景建议，如["服饰", "家居", "文创"]
    let confidence: Double              // AI提取置信度（0.0-1.0）
    let createdAt: Date                 // 提取时间
    
    // 初始化方法，提供默认值
    init(
        id: String = UUID().uuidString,
        sourceImageURL: String,
        svgData: Data,
        colorPalette: [PatternColor],
        structureTag: PatternStructure,
        applicableScenes: [String],
        confidence: Double,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.sourceImageURL = sourceImageURL
        self.svgData = svgData
        self.colorPalette = colorPalette
        self.structureTag = structureTag
        self.applicableScenes = applicableScenes
        self.confidence = confidence
        self.createdAt = createdAt
    }
    
    // 获取置信度的描述文本
    var confidenceText: String {
        switch confidence {
        case 0.9...1.0: return "极高"
        case 0.7..<0.9: return "高"
        case 0.5..<0.7: return "中等"
        default: return "较低"
        }
    }
    
    // 获取主色调（占比最高的颜色）
    var primaryColor: PatternColor? {
        colorPalette.max(by: { $0.proportion < $1.proportion })
    }
}
