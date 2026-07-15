import Foundation

enum MockData {
    
    // MARK: - 传承人
    static let artisans: [Artisan] = [
        Artisan(
            id: "artisan_1",
            name: "张秀英",
            avatar: "person.crop.circle.fill",
            level: .national,
            specialty: "苏绣",
            region: "江苏苏州",
            bio: "国家级苏绣非遗传承人，从艺45年，擅长双面绣和乱针绣。作品多次获中国工艺美术大师精品博览会金奖。",
            yearsOfExperience: 45,
            workCount: 32,
            followerCount: 12800,
            isVerified: true
        ),
        Artisan(
            id: "artisan_2",
            name: "李银生",
            avatar: "person.crop.circle.badge.checkmark",
            level: .provincial,
            specialty: "苗族银饰",
            region: "贵州凯里",
            bio: "省级苗族银饰锻造技艺传承人，家族三代银匠，擅长银丝编织和錾刻工艺。",
            yearsOfExperience: 30,
            workCount: 24,
            followerCount: 8600,
            isVerified: true
        ),
        Artisan(
            id: "artisan_3",
            name: "王剪梅",
            avatar: "person.crop.circle",
            level: .municipal,
            specialty: "陕北剪纸",
            region: "陕西安塞",
            bio: "市级剪纸非遗传承人，擅长窗花和礼花剪纸，风格粗犷豪放又不失细腻。",
            yearsOfExperience: 25,
            workCount: 56,
            followerCount: 5200,
            isVerified: true
        ),
        Artisan(
            id: "artisan_4",
            name: "陈瓷韵",
            avatar: "person.crop.artframe",
            level: .national,
            specialty: "景德镇青花瓷",
            region: "江西景德镇",
            bio: "国家级青花瓷绘制技艺传承人，独创\"水墨青花\"技法，将国画意境融入瓷器装饰。",
            yearsOfExperience: 40,
            workCount: 18,
            followerCount: 15600,
            isVerified: true
        ),
        Artisan(
            id: "artisan_5",
            name: "赵锦绣",
            avatar: "person.crop.square.fill",
            level: .provincial,
            specialty: "云锦织造",
            region: "江苏南京",
            bio: "省级云锦织造技艺传承人，精通传统提花织造工艺，致力于云锦纹样的数字化保护。",
            yearsOfExperience: 28,
            workCount: 15,
            followerCount: 6300,
            isVerified: true
        ),
    ]
    
    // MARK: - 共创任务
    static let tasks: [CoCreationTask] = {
        let calendar = Calendar.current
        let now = Date()
        
        return [
            CoCreationTask(
                id: "task_1",
                title: "为苏绣牡丹纹样设计现代丝巾",
                description: "希望将传统苏绣牡丹纹样应用到现代丝巾设计中，保留苏绣的精致感和色彩韵味，同时融入现代简约审美。",
                category: HeritageCategory.all[0], // 刺绣
                artisan: artisans[0],
                status: .open,
                deadline: calendar.date(byAdding: .day, value: 15, to: now)!,
                submissionCount: 3,
                maxSubmissions: 10,
                requirements: "1. 保留牡丹纹样的核心特征\n2. 配色可适度现代化\n3. 适合丝巾载体的构图\n4. 提供至少2个配色方案",
                referenceImages: ["photo.art.frame", "photo.stack"],
                materialPackID: "pack_1",
                rewardDescription: "入选方案将获得传承人亲笔签名苏绣作品一幅",
                createdAt: calendar.date(byAdding: .day, value: -5, to: now)!,
                isFeatured: true,
                viewCount: 1280
            ),
            CoCreationTask(
                id: "task_2",
                title: "苗族银饰纹样现代首饰设计",
                description: "将苗族传统银饰中的蝴蝶纹和鱼纹元素提取，设计适合日常佩戴的现代银饰首饰系列。",
                category: HeritageCategory.all[2], // 银饰
                artisan: artisans[1],
                status: .open,
                deadline: calendar.date(byAdding: .day, value: 20, to: now)!,
                submissionCount: 5,
                maxSubmissions: nil,
                requirements: "1. 提取蝴蝶纹或鱼纹核心元素\n2. 设计项链/耳环/手链三件套\n3. 兼顾传统韵味与现代审美\n4. 考虑工艺可行性",
                referenceImages: ["photo.art.frame"],
                materialPackID: "pack_2",
                rewardDescription: nil,
                createdAt: calendar.date(byAdding: .day, value: -3, to: now)!,
                isFeatured: true,
                viewCount: 860
            ),
            CoCreationTask(
                id: "task_3",
                title: "剪纸窗花元素文创产品设计",
                description: "以陕北传统剪纸窗花为基础，设计一系列文创产品（马克杯、手机壳、帆布包等），让剪纸艺术融入日常生活。",
                category: HeritageCategory.all[3], // 剪纸
                artisan: artisans[2],
                status: .open,
                deadline: calendar.date(byAdding: .day, value: 25, to: now)!,
                submissionCount: 8,
                maxSubmissions: 20,
                requirements: "1. 至少设计3种不同载体的产品\n2. 保留剪纸的镂空刻特色\n3. 色彩可突破传统红色\n4. 提供产品效果图",
                referenceImages: ["photo.art.frame", "photo.stack", "photo.on.rectangle"],
                materialPackID: "pack_3",
                rewardDescription: "入选方案作品将投入量产，设计师获得销售分成",
                createdAt: calendar.date(byAdding: .day, value: -7, to: now)!,
                isFeatured: true,
                viewCount: 2100
            ),
            CoCreationTask(
                id: "task_4",
                title: "青花瓷纹样家居装饰设计",
                description: "将景德镇经典青花瓷纹样应用到现代家居装饰品设计中，包括花瓶、台灯、挂画等。",
                category: HeritageCategory.all[1], // 陶瓷
                artisan: artisans[3],
                status: .reviewing,
                deadline: calendar.date(byAdding: .day, value: 5, to: now)!,
                submissionCount: 12,
                maxSubmissions: 15,
                requirements: "1. 保留青花蓝白配色基调\n2. 纹样可简化和现代化\n3. 适合现代家居风格\n4. 考虑量产工艺",
                referenceImages: ["photo.art.frame"],
                materialPackID: nil,
                rewardDescription: "优秀方案将与景德镇陶瓷工坊合作制作",
                createdAt: calendar.date(byAdding: .day, value: -20, to: now)!,
                isFeatured: false,
                viewCount: 3200
            ),
            CoCreationTask(
                id: "task_5",
                title: "云锦龙纹元素潮牌服饰设计",
                description: "将云锦传统龙纹、云纹元素融入现代潮牌服饰设计，打造\"国潮\"系列。",
                category: HeritageCategory.all[4], // 织锦
                artisan: artisans[4],
                status: .open,
                deadline: calendar.date(byAdding: .day, value: 30, to: now)!,
                submissionCount: 2,
                maxSubmissions: nil,
                requirements: "1. 提取龙纹或云纹核心元素\n2. 设计T恤/卫衣/外套任选\n3. 风格偏年轻化潮流\n4. 提供正面和背面设计",
                referenceImages: ["photo.art.frame", "photo.stack"],
                materialPackID: nil,
                rewardDescription: "入选设计将制作成实物并在平台发售",
                createdAt: calendar.date(byAdding: .day, value: -2, to: now)!,
                isFeatured: true,
                viewCount: 560
            ),
        ]
    }()
    
    // MARK: - 共创作品
    static let works: [CoCreationWork] = {
        let calendar = Calendar.current
        let now = Date()
        
        return [
            CoCreationWork(
                id: "work_1",
                title: "牡丹绽放·丝巾",
                description: "以苏绣经典牡丹纹样为灵感，将花瓣的层叠美感以现代渐变色彩呈现，保留苏绣精细线条感的同时赋予丝巾当代艺术气息。",
                coverImage: "photo.art.frame",
                galleryImages: ["photo.art.frame", "photo.stack"],
                category: HeritageCategory.all[0],
                task: tasks[0],
                artisan: artisans[0],
                designer: Designer(id: "designer_1", name: "林小溪", avatar: "person.circle.fill", specialty: "纺织品设计", workCount: 15, likeCount: 320),
                creationChain: [
                    CreationChainNode(id: "c1", title: "苏绣原作《国色天香》", contributorName: "张秀英", contributorRole: "传承人", description: "提供苏绣牡丹原作及纹样素材", timestamp: calendar.date(byAdding: .day, value: -20, to: now)!),
                    CreationChainNode(id: "c2", title: "AI纹样提取", contributorName: "故纸新语AI", contributorRole: "AI辅助", description: "从原作中提取核心牡丹纹样、配色方案及线条特征", timestamp: calendar.date(byAdding: .day, value: -19, to: now)!),
                    CreationChainNode(id: "c3", title: "丝巾设计", contributorName: "林小溪", contributorRole: "设计师", description: "将提取纹样重新构图，适配丝巾载体，设计两款配色方案", timestamp: calendar.date(byAdding: .day, value: -10, to: now)!),
                ],
                likeCount: 186,
                viewCount: 2340,
                createdAt: calendar.date(byAdding: .day, value: -10, to: now)!,
                isApproved: true
            ),
            CoCreationWork(
                id: "work_2",
                title: "蝶舞银丝·项链",
                description: "以苗族银饰蝴蝶纹为原型，采用现代极简线条重新诠释，银丝编织工艺呈现蝴蝶翅膀的轻盈感。",
                coverImage: "photo.art.frame",
                galleryImages: ["photo.art.frame"],
                category: HeritageCategory.all[2],
                task: tasks[1],
                artisan: artisans[1],
                designer: Designer(id: "designer_2", name: "周设计", avatar: "person.crop.circle.badge.moon", specialty: "首饰设计", workCount: 22, likeCount: 580),
                creationChain: [
                    CreationChainNode(id: "c4", title: "苗族银饰原作", contributorName: "李银生", contributorRole: "传承人", description: "提供传统苗族银饰蝴蝶纹银冠", timestamp: calendar.date(byAdding: .day, value: -25, to: now)!),
                    CreationChainNode(id: "c5", title: "现代设计转化", contributorName: "周设计", contributorRole: "设计师", description: "将蝴蝶纹简化为几何线条，保留银丝编织工艺特色", timestamp: calendar.date(byAdding: .day, value: -15, to: now)!),
                ],
                likeCount: 245,
                viewCount: 3100,
                createdAt: calendar.date(byAdding: .day, value: -15, to: now)!,
                isApproved: true
            ),
            CoCreationWork(
                id: "work_3",
                title: "剪影·手机壳系列",
                description: "将陕北剪纸的镂空艺术转化为手机壳设计，通过多层雕刻工艺还原剪纸的层次感，同时融入现代几何元素。",
                coverImage: "photo.art.frame",
                galleryImages: ["photo.art.frame", "photo.stack", "photo.on.rectangle"],
                category: HeritageCategory.all[3],
                task: tasks[2],
                artisan: artisans[2],
                designer: Designer(id: "designer_3", name: "陈创意", avatar: "person.crop.square", specialty: "产品设计", workCount: 8, likeCount: 150),
                creationChain: [
                    CreationChainNode(id: "c6", title: "陕北窗花原作", contributorName: "王剪梅", contributorRole: "传承人", description: "提供十二生肖及花卉窗花原作", timestamp: calendar.date(byAdding: .day, value: -18, to: now)!),
                    CreationChainNode(id: "c7", title: "产品化设计", contributorName: "陈创意", contributorRole: "设计师", description: "将窗花图案适配手机壳形态，设计多层雕刻方案", timestamp: calendar.date(byAdding: .day, value: -8, to: now)!),
                ],
                likeCount: 320,
                viewCount: 4200,
                createdAt: calendar.date(byAdding: .day, value: -8, to: now)!,
                isApproved: true
            ),
        ]
    }()
    
    // MARK: - 素材包
    static let materialPacks: [MaterialPack] = [
        MaterialPack(
            id: "pack_1",
            name: "苏绣牡丹纹样素材包",
            description: "从张秀英大师苏绣作品《国色天香》中提取的核心纹样素材，包含牡丹花瓣、叶片、枝干等矢量元素及传统配色方案。",
            sourceWork: "国色天香",
            artisan: artisans[0],
            materials: [
                MaterialItem(id: "m1", name: "牡丹花瓣纹样", type: .pattern, preview: "photo.art.frame", category: HeritageCategory.all[0], sourceArtisan: artisans[0], tags: ["牡丹", "花瓣", "苏绣"], downloadCount: 256, isVector: true),
                MaterialItem(id: "m2", name: "苏绣传统配色", type: .colorPalette, preview: "paintpalette.fill", category: HeritageCategory.all[0], sourceArtisan: artisans[0], tags: ["配色", "苏绣", "传统色"], downloadCount: 189, isVector: false),
                MaterialItem(id: "m3", name: "枝叶纹样元素", type: .element, preview: "leaf.fill", category: HeritageCategory.all[0], sourceArtisan: artisans[0], tags: ["枝叶", "纹样"], downloadCount: 145, isVector: true),
            ],
            createdAt: Date(),
            downloadCount: 320
        ),
        MaterialPack(
            id: "pack_2",
            name: "苗族银饰纹样素材包",
            description: "从李银生大师苗族银饰作品中提取的蝴蝶纹、鱼纹等核心纹样，包含银丝纹理和传统苗绣配色。",
            sourceWork: "蝴蝶妈妈银冠",
            artisan: artisans[1],
            materials: [
                MaterialItem(id: "m4", name: "蝴蝶纹样", type: .pattern, preview: "butterfly.fill", category: HeritageCategory.all[2], sourceArtisan: artisans[1], tags: ["蝴蝶", "苗银"], downloadCount: 198, isVector: true),
                MaterialItem(id: "m5", name: "鱼纹元素", type: .element, preview: "fish.fill", category: HeritageCategory.all[2], sourceArtisan: artisans[1], tags: ["鱼纹", "苗族"], downloadCount: 156, isVector: true),
            ],
            createdAt: Date(),
            downloadCount: 210
        ),
        MaterialPack(
            id: "pack_3",
            name: "陕北剪纸素材包",
            description: "从王剪梅大师剪纸作品中提取的窗花纹样，包含十二生肖、花卉、动物等经典剪纸图案。",
            sourceWork: "十二生肖窗花",
            artisan: artisans[2],
            materials: [
                MaterialItem(id: "m6", name: "花卉窗花纹样", type: .pattern, preview: "camera.macro", category: HeritageCategory.all[3], sourceArtisan: artisans[2], tags: ["窗花", "花卉", "剪纸"], downloadCount: 312, isVector: true),
                MaterialItem(id: "m7", name: "生肖剪纸模板", type: .template, preview: "doc.richtext", category: HeritageCategory.all[3], sourceArtisan: artisans[2], tags: ["生肖", "模板"], downloadCount: 267, isVector: true),
            ],
            createdAt: Date(),
            downloadCount: 380
        ),
    ]
    
    // MARK: - 知识图谱
    static let knowledgeGraph: KnowledgeGraph = {
        // 创建知识图谱节点
        let nodes: [KnowledgeNode] = [
            // 非遗项目节点
            KnowledgeNode(
                id: "heritage_suxiu",
                type: .heritage,
                title: "苏绣",
                subtitle: "国家级非遗项目",
                imageURL: nil,
                targetID: "heritage_suxiu",
                description: "中国四大名绣之一，发源于苏州地区"
            ),
            KnowledgeNode(
                id: "heritage_miaoyin",
                type: .heritage,
                title: "苗族银饰",
                subtitle: "省级非遗项目",
                imageURL: nil,
                targetID: "heritage_miaoyin",
                description: "苗族传统银饰锻造技艺"
            ),
            KnowledgeNode(
                id: "heritage_jianzhi",
                type: .heritage,
                title: "陕北剪纸",
                subtitle: "市级非遗项目",
                imageURL: nil,
                targetID: "heritage_jianzhi",
                description: "陕北地区传统剪纸艺术"
            ),
            
            // 传承人节点
            KnowledgeNode(
                id: "artisan_1",
                type: .artisan,
                title: "张秀英",
                subtitle: "国家级苏绣传承人",
                imageURL: nil,
                targetID: "artisan_1",
                description: "从艺45年，擅长双面绣和乱针绣"
            ),
            KnowledgeNode(
                id: "artisan_2",
                type: .artisan,
                title: "李银生",
                subtitle: "省级苗族银饰传承人",
                imageURL: nil,
                targetID: "artisan_2",
                description: "家族三代银匠，擅长银丝编织和錾刻"
            ),
            
            // 纹样节点
            KnowledgeNode(
                id: "pattern_mudan",
                type: .pattern,
                title: "牡丹纹",
                subtitle: "苏绣经典纹样",
                imageURL: nil,
                targetID: "pattern_mudan",
                description: "寓意富贵吉祥，花瓣层叠精美"
            ),
            KnowledgeNode(
                id: "pattern_hudie",
                type: .pattern,
                title: "蝴蝶纹",
                subtitle: "苗族银饰纹样",
                imageURL: nil,
                targetID: "pattern_hudie",
                description: "苗族蝴蝶妈妈传说，寓意生命起源"
            ),
            KnowledgeNode(
                id: "pattern_chuanghua",
                type: .pattern,
                title: "窗花纹",
                subtitle: "陕北剪纸纹样",
                imageURL: nil,
                targetID: "pattern_chuanghua",
                description: "传统窗花图案，寓意喜庆吉祥"
            ),
            
            // 技法节点
            KnowledgeNode(
                id: "technique_shuangmianxiu",
                type: .technique,
                title: "双面绣",
                subtitle: "苏绣核心技法",
                imageURL: nil,
                targetID: "technique_shuangmianxiu",
                description: "正反两面图案完全相同的刺绣技法"
            ),
            KnowledgeNode(
                id: "technique_yinsi",
                type: .technique,
                title: "银丝编织",
                subtitle: "苗族银饰技法",
                imageURL: nil,
                targetID: "technique_yinsi",
                description: "将银丝编织成各种图案的技艺"
            ),
            
            // 地域节点
            KnowledgeNode(
                id: "region_suzhou",
                type: .region,
                title: "苏州",
                subtitle: "江苏省",
                imageURL: nil,
                targetID: "region_suzhou",
                description: "苏绣发源地，江南水乡"
            ),
            KnowledgeNode(
                id: "region_kaili",
                type: .region,
                title: "凯里",
                subtitle: "贵州省",
                imageURL: nil,
                targetID: "region_kaili",
                description: "苗族银饰主要产地"
            ),
            
            // 文化寓意节点
            KnowledgeNode(
                id: "meaning_fugui",
                type: .meaning,
                title: "富贵吉祥",
                subtitle: "文化寓意",
                imageURL: nil,
                targetID: "meaning_fugui",
                description: "牡丹纹样的核心寓意"
            ),
            KnowledgeNode(
                id: "meaning_shengming",
                type: .meaning,
                title: "生命起源",
                subtitle: "文化寓意",
                imageURL: nil,
                targetID: "meaning_shengming",
                description: "蝴蝶纹在苗族文化中的寓意"
            ),
        ]
        
        // 创建知识图谱边（关系）
        let edges: [KnowledgeEdge] = [
            // 传承人 → 传承 → 非遗项目
            KnowledgeEdge(sourceID: "artisan_1", targetID: "heritage_suxiu", relation: "传承"),
            KnowledgeEdge(sourceID: "artisan_2", targetID: "heritage_miaoyin", relation: "传承"),
            
            // 纹样 → 属于 → 非遗项目
            KnowledgeEdge(sourceID: "pattern_mudan", targetID: "heritage_suxiu", relation: "属于"),
            KnowledgeEdge(sourceID: "pattern_hudie", targetID: "heritage_miaoyin", relation: "属于"),
            KnowledgeEdge(sourceID: "pattern_chuanghua", targetID: "heritage_jianzhi", relation: "属于"),
            
            // 技法 → 用于 → 非遗项目
            KnowledgeEdge(sourceID: "technique_shuangmianxiu", targetID: "heritage_suxiu", relation: "用于"),
            KnowledgeEdge(sourceID: "technique_yinsi", targetID: "heritage_miaoyin", relation: "用于"),
            
            // 非遗项目 → 源于 → 地域
            KnowledgeEdge(sourceID: "heritage_suxiu", targetID: "region_suzhou", relation: "源于"),
            KnowledgeEdge(sourceID: "heritage_miaoyin", targetID: "region_kaili", relation: "源于"),
            
            // 纹样 → 寓意 → 文化寓意
            KnowledgeEdge(sourceID: "pattern_mudan", targetID: "meaning_fugui", relation: "寓意"),
            KnowledgeEdge(sourceID: "pattern_hudie", targetID: "meaning_shengming", relation: "寓意"),
        ]
        
        return KnowledgeGraph(nodes: nodes, edges: edges)
    }()
}
