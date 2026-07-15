import Foundation

// MARK: - 知识图谱节点类型
/// 定义知识图谱中不同实体的类型，用于构建非遗知识网络
enum NodeType: String, Codable, CaseIterable {
    case heritage    // 非遗项目，如"苏绣"、"剪纸"
    case artisan     // 传承人，如"张秀英"
    case pattern     // 纹样，如"牡丹纹"
    case technique   // 技法，如"双面绣"
    case region      // 地域，如"苏州"
    case era         // 历史时期，如"清代"
    case meaning     // 文化寓意，如"团圆"
    
    // 获取节点类型的图标名称
    var iconName: String {
        switch self {
        case .heritage: return "building.columns.fill"
        case .artisan: return "person.crop.circle.badge.checkmark"
        case .pattern: return "square.on.square.intersection.dashed"
        case .technique: return "wrench.fill"
        case .region: return "map.fill"
        case .era: return "clock.fill"
        case .meaning: return "heart.fill"
        }
    }
    
    // 获取节点类型的颜色名称
    var colorName: String {
        switch self {
        case .heritage: return "EmbroideryRed"
        case .artisan: return "CeramicBlue"
        case .pattern: return "WeaveGold"
        case .technique: return "SilverGray"
        case .region: return "DyeIndigo"
        case .era: return "WoodBrown"
        case .meaning: return "PaperCutRed"
        }
    }
    
    // 获取节点类型的描述
    var description: String {
        switch self {
        case .heritage: return "非物质文化遗产项目"
        case .artisan: return "非遗传承人"
        case .pattern: return "传统纹样图案"
        case .technique: return "传统技艺技法"
        case .region: return "地域文化"
        case .era: return "历史时期"
        case .meaning: return "文化寓意象征"
        }
    }
}

// MARK: - 知识图谱节点
/// 知识图谱中的实体节点，代表非遗相关的各种实体（项目、传承人、纹样等）
struct KnowledgeNode: Identifiable, Codable, Hashable {
    let id: String
    let type: NodeType          // 节点类型
    let title: String           // 节点标题，如"苏绣"
    let subtitle: String        // 节点副标题，如"国家级非遗项目"
    let imageURL: String?       // 节点图片URL（可选）
    let targetID: String        // 点击跳转的目标实体ID
    let description: String?    // 节点详细描述（可选）
    
    // 初始化方法
    init(
        id: String = UUID().uuidString,
        type: NodeType,
        title: String,
        subtitle: String,
        imageURL: String? = nil,
        targetID: String,
        description: String? = nil
    ) {
        self.id = id
        self.type = type
        self.title = title
        self.subtitle = subtitle
        self.imageURL = imageURL
        self.targetID = targetID
        self.description = description
    }
}

// MARK: - 知识图谱边
/// 知识图谱中节点之间的关系连接，描述两个实体之间的关联
struct KnowledgeEdge: Codable, Hashable {
    let sourceID: String        // 起始节点ID
    let targetID: String        // 目标节点ID
    let relation: String        // 关系类型，如"传承"、"属于"、"寓意"
    
    // 初始化方法
    init(sourceID: String, targetID: String, relation: String) {
        self.sourceID = sourceID
        self.targetID = targetID
        self.relation = relation
    }
    
    // 获取关系的描述文本
    var relationDescription: String {
        switch relation {
        case "传承": return "传承人传承该非遗项目"
        case "属于": return "纹样属于该非遗项目"
        case "用于": return "技法用于该非遗项目"
        case "源于": return "非遗项目源于该地域"
        case "寓意": return "纹样具有该文化寓意"
        case "出现在": return "纹样出现在该历史时期"
        default: return "关联关系"
        }
    }
}

// MARK: - 知识图谱数据集合
/// 包含节点和边的完整知识图谱数据
struct KnowledgeGraph: Codable {
    let nodes: [KnowledgeNode]  // 图谱中的所有节点
    let edges: [KnowledgeEdge]  // 图谱中的所有边
    
    // 初始化方法
    init(nodes: [KnowledgeNode], edges: [KnowledgeEdge]) {
        self.nodes = nodes
        self.edges = edges
    }
    
    // 根据节点ID获取相关节点
    func relatedNodes(for nodeID: String) -> [KnowledgeNode] {
        // 找到所有与该节点有边连接的节点ID
        let relatedIDs = edges.compactMap { edge -> String? in
            if edge.sourceID == nodeID {
                return edge.targetID
            } else if edge.targetID == nodeID {
                return edge.sourceID
            }
            return nil
        }
        
        // 返回对应的节点
        return nodes.filter { relatedIDs.contains($0.id) }
    }
    
    // 根据节点ID获取相关边
    func relatedEdges(for nodeID: String) -> [KnowledgeEdge] {
        return edges.filter { $0.sourceID == nodeID || $0.targetID == nodeID }
    }
    
    // 根据节点ID获取节点
    func node(with id: String) -> KnowledgeNode? {
        return nodes.first { $0.id == id }
    }
}

// MARK: - 创作快照触发类型
/// 定义创作过程中自动保存快照的触发条件
enum SnapshotTrigger: String, Codable {
    case manual = "用户手动保存"      // 用户主动保存
    case aiSuggestion = "采纳AI建议"  // 采纳AI的建议后自动保存
    case autoSave = "自动保存"        // 定时自动保存
    
    // 获取触发类型的图标
    var iconName: String {
        switch self {
        case .manual: return "hand.tap.fill"
        case .aiSuggestion: return "wand.and.stars"
        case .autoSave: return "clock.arrow.circlepath"
        }
    }
}

// MARK: - 设计参数
/// 记录创作过程中的设计参数状态，用于版本回溯
struct DesignParameters: Codable, Hashable {
    var density: Double              // 纹样密集度（0.0-1.0）
    var scale: Double                // 纹样缩放比例（0.1-3.0）
    var rotation: Double             // 纹样旋转角度（0-360度）
    var colorScheme: String          // 配色方案名称
    var layoutMode: String           // 布局模式，如"居中"、"平铺"、"对称"
    
    // 初始化方法，提供默认值
    init(
        density: Double = 0.5,
        scale: Double = 1.0,
        rotation: Double = 0.0,
        colorScheme: String = "原始配色",
        layoutMode: String = "居中"
    ) {
        self.density = density
        self.scale = scale
        self.rotation = rotation
        self.colorScheme = colorScheme
        self.layoutMode = layoutMode
    }
}

// MARK: - 创作快照
/// 记录创作过程中的某个状态快照，支持版本管理和历史回溯
struct CreationSnapshot: Identifiable, Codable {
    let id: String
    let timestamp: Date                  // 快照保存时间
    let thumbnailData: Data?             // 缩略图数据（可选）
    let parameterState: DesignParameters // 当时的设计参数状态
    let trigger: SnapshotTrigger         // 触发保存的原因
    let aiSuggestion: String?            // 触发的AI建议内容（可选）
    let note: String?                    // 用户备注（可选）
    
    // 初始化方法
    init(
        id: String = UUID().uuidString,
        timestamp: Date = Date(),
        thumbnailData: Data? = nil,
        parameterState: DesignParameters,
        trigger: SnapshotTrigger,
        aiSuggestion: String? = nil,
        note: String? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.thumbnailData = thumbnailData
        self.parameterState = parameterState
        self.trigger = trigger
        self.aiSuggestion = aiSuggestion
        self.note = note
    }
    
    // 获取快照的时间显示文本
    var timeText: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
