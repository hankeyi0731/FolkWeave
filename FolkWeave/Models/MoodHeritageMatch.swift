import Foundation

// MARK: - 情绪类型枚举
/// 定义用户可选择的情绪状态，用于匹配对应的非遗纹样
enum MoodType: String, Codable, CaseIterable, Identifiable {
    case calm = "平静"        // 平静安宁的情绪
    case anxious = "焦虑"     // 焦虑不安的情绪
    case joyful = "喜悦"      // 开心快乐的情绪
    case nostalgic = "思念"   // 怀念思念的情绪
    case angry = "愤怒"       // 生气愤怒的情绪
    case lonely = "孤独"      // 孤单寂寞的情绪
    case hopeful = "期待"     // 充满希望的情绪
    case confused = "迷茫"    // 困惑迷茫的情绪
    
    // Identifiable 协议要求
    var id: String { self.rawValue }
    
    // 获取情绪对应的图标名称
    var iconName: String {
        switch self {
        case .calm: return "leaf.fill"
        case .anxious: return "wind"
        case .joyful: return "sun.max.fill"
        case .nostalgic: return "heart.circle.fill"
        case .angry: return "flame.fill"
        case .lonely: return "moon.stars.fill"
        case .hopeful: return "sparkles"
        case .confused: return "cloud.fog.fill"
        }
    }
    
    // 获取情绪对应的颜色名称
    var colorName: String {
        switch self {
        case .calm: return "CeramicBlue"
        case .anxious: return "DyeIndigo"
        case .joyful: return "PaperCutRed"
        case .nostalgic: return "EmbroideryRed"
        case .angry: return "LacquerBlack"
        case .lonely: return "SilverGray"
        case .hopeful: return "WeaveGold"
        case .confused: return "WoodBrown"
        }
    }
    
    // 获取情绪的简短描述
    var description: String {
        switch self {
        case .calm: return "内心平和，寻求宁静"
        case .anxious: return "心神不宁，需要安抚"
        case .joyful: return "心情愉悦，想要分享"
        case .nostalgic: return "怀念过往，思念远方"
        case .angry: return "情绪激动，需要宣泄"
        case .lonely: return "独自一人在，渴望连接"
        case .hopeful: return "充满期待，展望未来"
        case .confused: return "方向不明，需要指引"
        }
    }
}

// MARK: - 情绪与非遗纹样的匹配结果
/// 根据用户选择的情绪，AI匹配出的非遗纹样及其文化寓意
struct MoodHeritageMatch: Identifiable, Hashable {
    let id: String
    let mood: MoodType                      // 用户选择的情绪类型
    let patternName: String                 // 匹配的纹样名称
    let patternImage: String                // 纹样图片（SF Symbol或图片名）
    let culturalMeaning: String             // 纹样的文化寓意解释
    let creativePrompt: String              // 创作引导文案，鼓励用户进行创作
    let relatedCategory: HeritageCategory   // 关联的非遗类别
    let relatedArtisan: Artisan?            // 关联的传承人（可选）
    
    // 初始化方法
    init(
        id: String = UUID().uuidString,
        mood: MoodType,
        patternName: String,
        patternImage: String,
        culturalMeaning: String,
        creativePrompt: String,
        relatedCategory: HeritageCategory,
        relatedArtisan: Artisan? = nil
    ) {
        self.id = id
        self.mood = mood
        self.patternName = patternName
        self.patternImage = patternImage
        self.culturalMeaning = culturalMeaning
        self.creativePrompt = creativePrompt
        self.relatedCategory = relatedCategory
        self.relatedArtisan = relatedArtisan
    }
    
    // 静态方法：根据情绪类型获取预设的匹配结果
    static func matchForMood(_ mood: MoodType) -> MoodHeritageMatch {
        switch mood {
        case .calm:
            return MoodHeritageMatch(
                mood: .calm,
                patternName: "青花纹",
                patternImage: "cup.and.saucer.fill",
                culturalMeaning: "青花瓷纹样寓意清雅高洁，蓝白相间的色彩带来内心的宁静与平和",
                creativePrompt: "这份宁静让你想起了什么？用AI设计师把这份平静变成一件作品吧",
                relatedCategory: HeritageCategory.all[1], // 陶瓷
                relatedArtisan: MockData.artisans[3]
            )
        case .anxious:
            return MoodHeritageMatch(
                mood: .anxious,
                patternName: "扎染波涛纹",
                patternImage: "water.waves",
                culturalMeaning: "扎染的波涛纹样寓意人生起伏，波纹层层叠叠最终归于平静",
                creativePrompt: "让这起伏的纹样帮你找到内心的节奏，用它设计一件能安抚心灵的作品",
                relatedCategory: HeritageCategory.all[7], // 染织
                relatedArtisan: nil
            )
        case .joyful:
            return MoodHeritageMatch(
                mood: .joyful,
                patternName: "剪纸喜鹊登梅",
                patternImage: "scissors",
                culturalMeaning: "喜鹊登梅是传统剪纸中的吉祥图案，寓意喜事临门、好运将至",
                creativePrompt: "把这份喜悦分享给更多人！用这个吉祥纹样设计一件充满福气的作品",
                relatedCategory: HeritageCategory.all[3], // 剪纸
                relatedArtisan: MockData.artisans[2]
            )
        case .nostalgic:
            return MoodHeritageMatch(
                mood: .nostalgic,
                patternName: "苏绣并蒂莲",
                patternImage: "leaf.fill",
                culturalMeaning: "并蒂莲寓意团圆美满、夫妻恩爱，是思念亲人时的最佳寄托",
                creativePrompt: "这个纹样让你想起了谁？用AI设计师把思念变成一件礼物，送给你想念的人",
                relatedCategory: HeritageCategory.all[0], // 刺绣
                relatedArtisan: MockData.artisans[0]
            )
        case .angry:
            return MoodHeritageMatch(
                mood: .angry,
                patternName: "漆器火焰纹",
                patternImage: "flame.fill",
                culturalMeaning: "漆器上的火焰纹样寓意热情与力量，将愤怒转化为创造的动力",
                creativePrompt: "让这份力量通过创作释放出来，用火焰纹样设计一件充满能量的作品",
                relatedCategory: HeritageCategory.all[5], // 漆器
                relatedArtisan: nil
            )
        case .lonely:
            return MoodHeritageMatch(
                mood: .lonely,
                patternName: "织锦缠枝纹",
                patternImage: "square.grid.3x3.fill",
                culturalMeaning: "缠枝纹寓意万物相连、生生不息，提醒你并不孤单",
                creativePrompt: "这份纹样诉说着连接的故事，用它设计一件作品，感受与世界的联系",
                relatedCategory: HeritageCategory.all[4], // 织锦
                relatedArtisan: MockData.artisans[4]
            )
        case .hopeful:
            return MoodHeritageMatch(
                mood: .hopeful,
                patternName: "云锦祥云纹",
                patternImage: "cloud.fill",
                culturalMeaning: "祥云纹寓意吉祥如意、前程似锦，承载着对美好未来的期许",
                creativePrompt: "带着这份期许，用祥云纹样设计一件属于你的幸运符",
                relatedCategory: HeritageCategory.all[4], // 织锦
                relatedArtisan: MockData.artisans[4]
            )
        case .confused:
            return MoodHeritageMatch(
                mood: .confused,
                patternName: "银饰迷宫纹",
                patternImage: "circle.grid.cross.fill",
                culturalMeaning: "苗族银饰的迷宫纹样寓意寻找出路，在复杂中找到方向",
                creativePrompt: "让这份古老的智慧指引你，用迷宫纹样设计一件帮你找到方向的作品",
                relatedCategory: HeritageCategory.all[2], // 银饰
                relatedArtisan: MockData.artisans[1]
            )
        }
    }
}
