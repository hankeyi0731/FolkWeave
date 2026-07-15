import Foundation

/// 非遗类别
struct HeritageCategory: Identifiable, Hashable {
    let id: String
    let name: String
    let icon: String          // SF Symbol
    let color: String         // 颜色名称
    let description: String
    let workCount: Int        // 该类别下作品数量
    
    static let all: [HeritageCategory] = [
        .init(id: "embroidery", name: "刺绣", icon: "needle.fill", color: "EmbroideryRed", description: "苏绣、湘绣、蜀绣、粤绣", workCount: 128),
        .init(id: "ceramic", name: "陶瓷", icon: "cup.and.saucer.fill", color: "CeramicBlue", description: "景德镇、德化、宜兴紫砂", workCount: 96),
        .init(id: "silverware", name: "银饰", icon: "sparkles", color: "SilverGray", description: "苗族银饰、藏银工艺", workCount: 64),
        .init(id: "papercut", name: "剪纸", icon: "scissors", color: "PaperCutRed", description: "北方剪纸、南方剪纸", workCount: 87),
        .init(id: "weaving", name: "织锦", icon: "square.grid.3x3.fill", color: "WeaveGold", description: "云锦、蜀锦、宋锦", workCount: 53),
        .init(id: "lacquer", name: "漆器", icon: "drop.fill", color: "LacquerBlack", description: "福州脱胎漆器、扬州漆器", workCount: 41),
        .init(id: "woodcarving", name: "木雕", icon: "tree.fill", color: "WoodBrown", description: "东阳木雕、潮州木雕", workCount: 38),
        .init(id: "dyeing", name: "染织", icon: "paintpalette.fill", color: "DyeIndigo", description: "蜡染、扎染、蓝印花布", workCount: 72),
    ]
}
