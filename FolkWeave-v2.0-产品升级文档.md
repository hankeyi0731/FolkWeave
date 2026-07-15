---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: 83825abc6dcd16e13d4ce6177abc12ca_1a7dd9c5793d11f1b3d35254007bceed
    ReservedCode1: zLhUyaP4JvVqBH+PjG4gzwZNMLKijX2mpyaouGq5X7xK5aVhRwm06T+UFvQwaUge02MOIW9gPE2J8JZAFEdTGuufQnFIGyflH1ZidqPCA2oJcB01iHtJcXPAhOZ0vLE+63dyFIYb1oHVaWMzscP4rH8IfBb/doNddcDmKb6pkYxrr5GugruwQ+IV6IU=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: 83825abc6dcd16e13d4ce6177abc12ca_1a7dd9c5793d11f1b3d35254007bceed
    ReservedCode2: zLhUyaP4JvVqBH+PjG4gzwZNMLKijX2mpyaouGq5X7xK5aVhRwm06T+UFvQwaUge02MOIW9gPE2J8JZAFEdTGuufQnFIGyflH1ZidqPCA2oJcB01iHtJcXPAhOZ0vLE+63dyFIYb1oHVaWMzscP4rH8IfBb/doNddcDmKb6pkYxrr5GugruwQ+IV6IU=
---

# FolkWeave v2.0 产品升级文档

> 交付对象：Trae AI 编程助手
> 目标：基于竞品深挖分析结论，对故纸新语·AI古籍活化引擎（FolkWeave）进行战略性升级
> 当前版本：v1.0（SwiftUI iOS App，5个Tab + Mock数据，PRD P0已定义）
> 升级目标版本：v2.0

---

## 一、为什么升级 —— 竞品态势

### 1.1 威胁格局变化

363个高质量作品扫描 + 113个深挖拆解后，C3方向的竞争态势如下：

| 维度 | 变化 |
|------|------|
| 威胁数量 | 从中 → 7个，低 → 6个 |
| 最大变化 | **剪纸奇缘**已具备"用户调参→AI生成剪纸"的用户参与创作机制，逼近"共创"边界 |
| 跨界信号 | **偶的江湖**开辟了"非遗×情绪管理"的新路径——非遗从"需要被保护"变为"主动被需要" |
| 新增威胁 | AI非遗英歌舞（互动测试→生成→分享→实体化闭环）、遗境探秘（沉浸式互动叙事） |

**核心判断**：竞品正从"纯展示"向"用户参与"演进。C3的"共创平台"定位仍然有效，但先发窗口正在收窄。剪纸奇缘只要加一个"协作编辑"功能，就能直接威胁C3的差异化。

### 1.2 当前产品的五大弱点（对照五大弱点聚类自我诊断）

| 弱点类型 | 当前FolkWeave状态 | 严重程度 |
|----------|------------------|---------|
| **场景虚设型** | Mock数据驱动，无真实AI能力运行。素材提取、风格迁移、智能匹配均为空壳 | 🔴 致命 |
| **单向输出型** | 共创流程本质是：发布任务→提交作品→评审。缺少AI作为"协作者"参与多轮迭代 | 🟡 中等 |
| **数据孤岛型** | 仅处理静态图片。非遗的核心是多模态——纹样+技法+故事+音视频，当前建模维度单一 | 🟡 中等 |
| **壁垒空洞型** | 传承人认证和素材库是结构性壁垒，但目前只在PRD层面，代码中无任何实现 | 🔴 高风险 |
| **底座脆弱型** | 所有AI能力（纹样提取/风格迁移/智能匹配）全依赖外部API调用，无自有模型/算法 | 🟡 中等 |

### 1.3 参考信号：必须吸收的竞品亮点

| 竞品 | 可借鉴点 | 集成方式 |
|------|---------|---------|
| 偶的江湖 | 非遗作为"情绪容器"，让文化符号承载心理需求 | v2.0新增"情绪化非遗入口"模块 |
| 剪纸奇缘 | LoRA模型可选风格+参数调优 | AI共创引擎做风格参数面板 |
| 遗境探秘 | 知识卡片收集的游戏化机制 | 知识图谱的"发现→收集→解锁"体验层 |
| 留痕Demo | "非标准数据结构化"的需求定义方法论 | 纹样提取不只是像素级，而是将"手艺人经验"结构化为可调参数 |

---

## 二、v2.0 核心升级方向

### 方向1：从"Mock界面"到"真实AI共创闭环"（解决场景虚设）

当前所有AI功能是占位符。v2.0的核心目标是：**让一个用户能在3分钟内完成一条完整的"上传非遗作品→AI提取纹样→基于纹样设计创作→提交共创"的真实链路**。

### 方向2：从"工具式创作"到"情绪化入口"（吸收偶的江湖信号）

用户来FolkWeave不只是"我要设计一个东西"，也可以是"我今天心情很乱，我想找一个能表达我的非遗图案"。新增"心情选纹样"模式——让非遗从创作素材变成情感容器。

### 方向3：从"素材库"到"知识图谱"（解决数据孤岛+壁垒空洞）

当前Material模型只有图片+名称。升级为：每条纹样绑定背后的故事、技法、地域、传承人关系、文化寓意，形成可查询可推理的知识图谱。这是通用AI做不到的垂直数据壁垒。

### 方向4：从"发布→提交"到"多轮AI协作"（解决单向输出）

当前共创任务模式是"传承人发需求→设计师提交→传承人评审"。升级为：AI作为"协作者"参与每个环节——AI根据传承人的反馈自动调整设计、AI给设计师提供风格建议、AI在评审阶段做初步筛选。让AI真正成为创作过程的参与者而非旁观者。

---

## 三、功能升级清单

### 模块1：AI共创引擎 CoCreationEngine（高优先级）

**当前状态**：不存在。PRD中描述但代码中为零。

**升级目标**：实现最小可运行的AI纹样提取+风格应用闭环。

#### 1.1 非遗纹样智能提取器（PatternExtractor）

```
输入：传承人上传的非遗作品照片
处理：
  1. 目标检测 → 定位纹样区域（刺绣/剪纸/陶瓷纹样等）
  2. 轮廓提取 → 生成矢量路径（SVG）
  3. 色彩分析 → 提取主色调+配色方案（Pantone映射）
  4. 结构抽象 → 识别纹样组织规律（对称/连续/中心放射/四方连续）
输出：
  - 可编辑SVG矢量文件
  - 色彩方案（3-6色）
  - 纹样结构标签（对称型/连续型/自由型）
  - 适用场景建议（服饰/家居/文创/包装）
```

技术方案：Gemini 2.0 Flash 视觉模型 + 本地Vision框架做预处理。核心不是追求100%精度，而是让输出"可被设计师二次编辑"。

#### 1.2 AI风格迁移工具（StyleTransfer）

```
输入：用户上传的应用场景图（如空白T恤/帆布包）+ 选中的非遗纹样素材包
处理：
  1. 理解应用场景图的物体边界和透视
  2. 将非遗纹样适配变形到目标表面
  3. 保持纹样原始配色或允许用户调色
  4. 生成多角度预览图（正面/侧面/细节）
输出：3-5张预览图，支持风格参数调节（密集度/大小/旋转角度/配色方案）
```

#### 1.3 新Model层

```swift
// Models/AIExtractedPattern.swift
struct AIExtractedPattern: Identifiable, Codable {
    let id: String
    let sourceImageURL: String          // 原始非遗作品图
    let svgData: Data                   // 矢量纹样
    let colorPalette: [PatternColor]    // 配色方案
    let structureTag: PatternStructure  // 纹样结构标签
    let applicableScenes: [String]      // 适用场景建议
    let confidence: Double              // AI提取置信度
    let createdAt: Date
}

struct PatternColor: Codable {
    let hex: String
    let pantoneCode: String?
    let role: String  // "主色"/"辅色"/"点缀"
    let proportion: Double  // 占比
}

enum PatternStructure: String, Codable, CaseIterable {
    case symmetric = "对称型"
    case continuous = "连续型"
    case radial = "中心放射"
    case freeform = "自由型"
    case gridBased = "四方连续"
}
```

---

### 模块2：情绪化非遗入口 MoodHeritage（中优先级）

**当前状态**：不存在。

**升级目标**：新增一个"心情入口"，让用户通过情绪找到对应的非遗元素，降低使用门槛。从"学会用工具"变成"找到表达我的东西"。

#### 2.1 心情选择器

```
首页新增长条卡片："今天心情怎么样？"
点击展开 → 情绪轮盘（平静/焦虑/喜悦/思念/愤怒/孤独/期待/迷茫）
选择一个情绪 → AI匹配对应的非遗纹样
  - 思念 → 苏绣"并蒂莲"纹样（寓意团圆）
  - 焦虑 → 扎染"波涛纹"（寓意起伏归于平静）
  - 喜悦 → 剪纸"喜鹊登梅"（吉祥喜庆）
  - 孤独 → 织锦"缠枝纹"（寓意万物相连）
```

#### 2.2 情绪→创作引导

选完情绪→纹样后，不是直接结束，而是引导创作：
- "这个纹样让你想起了什么？用AI设计师把记忆变成画面吧"
- "用这个纹样做一件东西，送给你想念的人？"

#### 2.3 新Model/UI层

```swift
// Models/MoodHeritageMatch.swift
struct MoodHeritageMatch: Identifiable {
    let id: String
    let mood: String                    // 情绪类型
    let patternName: String             // 匹配的纹样名称
    let patternImage: String            // 纹样图片
    let culturalMeaning: String         // 文化寓意解释
    let creativePrompt: String          // 创作引导文案
    let relatedCategory: HeritageCategory
}
```

UI更新：HomeView顶部新增 `MoodEntryCard`，位于分类导航上方。心情轮盘用自定义圆形控件，8个情绪选项均匀分布。

---

### 模块3：非遗知识图谱 HeritageKnowledgeGraph（中优先级）

**当前状态**：不存在。HeritageCategory只有名称+图标+描述，缺少深层关系。

**升级目标**：建立非遗实体之间的关联，从"素材列表"升级为"可探索的知识网络"。这是通用AI无法复制的垂直数据壁垒。

#### 3.1 知识图谱节点与边

```
节点类型：
  - 非遗项目（如"苏绣"）
  - 传承人（如"张奶奶"）
  - 纹样（如"并蒂莲纹"）
  - 技法（如"双面绣"）
  - 地域（如"苏州"）
  - 历史时期（如"清代"）
  - 文化寓意（如"团圆"）

边类型：
  - 传承人 → 传承 → 非遗项目
  - 纹样 → 属于 → 非遗项目
  - 技法 → 用于 → 非遗项目
  - 非遗项目 → 源于 → 地域
  - 纹样 → 寓意 → 文化寓意
  - 纹样 → 出现在 → 历史时期
```

#### 3.2 用户端的"发现"体验

```
纹样详情页新增"知识图谱"卡片：
  - "这个纹样来自哪个传承人？"
  - "同一技法下还有哪些纹样？"
  - "这个文化寓意还出现在哪些非遗中？"
  
点击任一节点 → 跳转到对应的详情页（传承人主页/技法介绍/同类纹样列表）
形成"发现→点击→再发现"的探索闭环
```

#### 3.3 新Model层

```swift
// Models/KnowledgeNode.swift
struct KnowledgeNode: Identifiable, Codable {
    let id: String
    let type: NodeType
    let title: String
    let subtitle: String
    let imageURL: String?
    let targetID: String  // 点击跳转的目标实体ID
}

enum NodeType: String, Codable {
    case heritage    // 非遗项目
    case artisan     // 传承人
    case pattern     // 纹样
    case technique   // 技法
    case region      // 地域
    case era         // 历史时期
    case meaning     // 文化寓意
}

// Models/KnowledgeEdge.swift
struct KnowledgeEdge: Codable {
    let sourceID: String
    let targetID: String
    let relation: String  // "传承"/"属于"/"寓意"/"源于"/"用于"
}
```

---

### 模块4：多模态素材系统 MultiModalMaterial（中优先级）

**当前状态**：Material模型只有图片URL+名称+标签。数据维度单一。

**升级目标**：每条非遗素材升级为多模态档案——不只一张图，而是纹样+技法视频+传承人讲述音频+文化背景文字。

#### 4.1 升级后的Material模型

```swift
// Models/MultiModalMaterial.swift
struct MultiModalMaterial: Identifiable, Codable {
    let id: String
    let title: String
    let category: HeritageCategory
    
    // 多模态资产
    var visualAssets: [VisualAsset]      // 图片/纹样矢量图/3D扫描
    var videoAssets: [VideoAsset]        // 技法演示视频
    var audioAssets: [AudioAsset]        // 传承人口述
    var textAssets: [TextAsset]          // 文化背景/技法说明/故事
    
    // 溯源信息
    let originalArtifact: String         // 原始作品名称
    let heritageProject: String          // 所属非遗项目
    let inheritorID: String              // 传承人ID
    let region: String                   // 地域
    let era: String                      // 历史时期
    let culturalMeaning: String          // 文化寓意
    
    // 创作信息
    let creativeTags: [String]           // 创作灵感标签
    let moodTags: [String]               // 情绪标签（连接到情绪入口）
    var usageRights: UsageRights         // 使用权限
    
    let createdAt: Date
}

struct VisualAsset: Codable {
    let type: VisualAssetType  // "原始照片"/"矢量纹样"/"3D模型"/"细节特写"
    let url: String
    let width: Int
    let height: Int
}

struct VideoAsset: Codable {
    let url: String
    let thumbnailURL: String
    let duration: Double
    let description: String  // "传承人演示双面绣技法"
}

struct AudioAsset: Codable {
    let url: String
    let duration: Double
    let transcript: String   // AI生成的文字稿
    let speaker: String      // 讲述者
}

struct TextAsset: Codable {
    let type: TextAssetType  // "文化背景"/"技法说明"/"民间故事"/"设计建议"
    let content: String      // Markdown格式
}

enum UsageRights: String, Codable {
    case open = "开放使用"           // 任何人可用
    case attribution = "需署名"       // 使用需注明传承人
    case permission = "需申请授权"    // 使用前需传承人同意
    case restricted = "禁止商用"      // 仅限非商业用途
}
```

#### 4.2 素材详情页重构

当前Material只在MockData中以简单结构存在。v2.0的素材详情页分四层：
1. **视觉层**：图片轮播+矢量纹样可缩放+色彩方案展示
2. **技法层**：视频播放+分步图解（AI从视频中提取关键帧+文字说明）
3. **故事层**：传承人口述音频+文字稿+文化背景阅读
4. **关联层**：知识图谱卡片（同类纹样/同技法作品/同传承人其他作品）

---

### 模块5：协作式创作工作台 Workspace 2.0（高优先级）

**当前状态**：WorkspaceView 是一个占位页面。

**升级目标**：实现真正的"AI协作者"模式——不是用户单向操作工具，而是AI主动参与创作过程。

#### 5.1 AI协作者角色

```
AI在创作过程中的三种角色：

1. 设计顾问（DesignAdvisor）
   - "这个纹样适合密集排列还是稀疏排列？建议试试XX"
   - "你选的配色和纹样原始色彩冲突，要不要看看传承人常用的配色方案？"
   - 从知识图谱中调取同类纹样的创作案例做参考

2. 风格导航员（StyleNavigator）
   - "你想保持传统风格还是做现代化改造？"
   - 提供2-3个风格方向供用户选择（传统复刻/现代简化/跨界融合）
   - 每个方向展示参考效果

3. 反馈引擎（FeedbackEngine）
   - 用户每完成一步操作，AI给出即时反馈
   - "纹样放大后边缘模糊，建议调整分辨率"
   - "这个位置应用纹样可能会被裁剪，建议左移10%"
```

#### 5.2 Workspace 界面重构

```
┌─────────────────────────────┐
│  [素材库]  [画布区域]  [AI助手] │
│  ┌─────┐  ┌─────────┐  ┌───┐ │
│  │纹样1 │  │         │  │💬 │ │
│  │纹样2 │  │  预览区  │  │建议│ │
│  │配色A │  │         │  │   │ │
│  │配色B │  │         │  │   │ │
│  │技法  │  │         │  │   │ │
│  └─────┘  └─────────┘  └───┘ │
│  [参数面板：密集度/大小/旋转/配色] │
└─────────────────────────────┘
```

左侧：素材库（从Module4的多模态素材加载）
中间：实时预览画布（支持手势缩放/旋转/拖拽）
右侧：AI助手面板（输入框+历史建议+快捷操作）
底部：参数调节栏

#### 5.3 创作历史与版本管理

每次AI建议被采纳或用户手动调整，自动保存快照：
```swift
// Models/CreationSnapshot.swift
struct CreationSnapshot: Identifiable, Codable {
    let id: String
    let timestamp: Date
    let thumbnailData: Data
    let parameterState: DesignParameters
    let trigger: SnapshotTrigger  // "用户手动保存"/"采纳AI建议"/"自动保存"
    let aiSuggestion: String?     // 触发的AI建议内容
}
```

用户可随时回退到任意历史版本。

---

### 模块6：传承人数字档案 ArtisanArchive（低优先级）

**当前状态**：Artisan模型只有名字+头像+评级+简介。信息深度不足。

**升级目标**：每位传承人拥有结构化的数字档案，这是"活态传承"的核心载体。

#### 6.1 升级后的Artisan模型

```swift
// Models/ArtisanArchive.swift
extension Artisan {
    // 新增字段
    var birthYear: Int?
    var heritageProject: String?           // 所属非遗项目
    var certificationLevel: CertificationLevel  // 国家级/省级/市级
    var apprenticeshipLineage: String?     // 师承谱系
    var signatureTechnique: String?        // 代表技法
    var biography: String?                 // 个人简介（Markdown）
    var audioInterview: String?            // 口述史音频URL
    var videoDemonstration: String?        // 技法演示视频URL
    var materialCount: Int                 // 贡献的素材数量
    var coCreationCount: Int               // 参与的共创作品数
    var apprenticeCount: Int               // 线上学员数量
    var achievementBadges: [ArtisanBadge]  // 成就徽章
}

enum CertificationLevel: String, Codable, CaseIterable {
    case national = "国家级"
    case provincial = "省级"
    case municipal = "市级"
    case folk = "民间艺人"
}

struct ArtisanBadge: Identifiable, Codable {
    let id: String
    let name: String  // "素材贡献大师"/"共创先锋"/"桃李满天下"
    let icon: String  // SF Symbol
    let description: String
    let earnedAt: Date
}
```

#### 6.2 传承人主页重构

```
传承人主页分层：
1. 信息卡片：头像+姓名+评级+非遗项目+师承+代表技法
2. 口述史播放器：传承人原声讲述非遗故事
3. 技法演示视频
4. 贡献的素材网格（支持按纹样类型筛选）
5. 参与的共创作品时间线
6. 线上学员展示
7. 成就徽章墙
```

---

## 四、UI全局升级

### 4.1 Tab结构（保持5个Tab，内容升级）

| Tab | 当前 | v2.0 |
|-----|------|------|
| 首页 Home | 分类导航+热门任务 | 新增顶部情绪入口卡片（MoodEntryCard），下方保持分类和热门任务 |
| 任务墙 TaskWall | 任务卡片列表 | 新增AI推荐排序（"适合你的任务"），任务卡片显示素材预览缩略图 |
| 创作 Workspace | 占位页面 | 重构为AI协作工作台（Module5） |
| 作品墙 WorksWall | 作品网格 | 新增创作链可视化展示（原始纹样→传承人→设计师→成品的时间线动画） |
| 我的 Profile | 基础信息 | 新增创作历史/收藏素材/参与任务/成就徽章 |

### 4.2 新增全局组件

- **CreationChainView**：可复用的创作链展示组件（动画时间线）
- **KnowledgeGraphCard**：可复用的知识图谱关联卡片（横向滚动节点列表）
- **AIAdvisorBubble**：AI建议气泡组件（带采纳/忽略按钮）
- **MoodWheelView**：情绪轮盘选择器（自定义圆形手势控件）

---

## 五、技术架构建议

### 5.1 后端服务层（新增）

当前FolkWeave完全运行在本地，无后端。v2.0需要引入轻量后端支撑AI能力：

```
架构：
  iOS App (SwiftUI)
      │
      ├── 本地：Vision框架（图像预处理）、CoreData（本地缓存）、Metal（实时渲染预览）
      │
      └── 云端API（按需调用，不依赖常驻连接）：
           ├── AI纹样提取（Gemini 2.0 Flash Vision）
           ├── AI风格迁移（Stable Diffusion Inpainting + ControlNet）
           ├── AI协作建议（Claude/GPT生成建议文本）
           └── 知识图谱查询（Neo4j / 轻量SQLite图结构）
```

### 5.2 离线降级策略

当无网络时：
- 纹样提取 → 降级为本地Vision框架做基础轮廓检测（精度降低但可用）
- 风格迁移 → 降级为本地CoreImage做基础滤镜+变形
- AI建议 → 显示缓存的静态建议列表
- 知识图谱 → 使用本地预置的SQLite图数据（基础节点关系）

### 5.3 数据层升级

```
新增CoreData实体：
  - AIExtractedPatternEntity
  - MultiModalMaterialEntity
  - KnowledgeNodeEntity
  - KnowledgeEdgeEntity
  - CreationSnapshotEntity
  - MoodHeritageMatchEntity

现有@Observable AppStore保留作为视图层状态管理，
CoreData作为持久化层。
```

---

## 六、开发优先级与里程碑

### Milestone 1：AI闭环可行（第1-3天，最高优先级）

**目标**：让一条完整的AI共创链路真实跑通。

- [ ] Module1.1: 纹样提取器（接入Gemini API，输出SVG+配色）
- [ ] Module1.2: 风格迁移预览（接入Stable Diffusion，输出3张预览图）
- [ ] Workspace基础重构：左侧素材+中间画布+右侧AI面板（先做占位交互，AI建议用Mock）
- [ ] 端到端流程验证：上传作品 → AI提取纹样 → 选择应用场景 → 预览效果

### Milestone 2：情绪入口+知识图谱（第4-6天）

- [ ] Module2: 情绪轮盘UI + 纹样匹配逻辑
- [ ] Module3: 知识图谱数据模型 + 纹样详情页的KnowledgeGraphCard
- [ ] 首页顶部新增MoodEntryCard

### Milestone 3：协作工作台+多模态素材（第7-9天）

- [ ] Module5: AI协作者三种角色（设计顾问/风格导航/反馈引擎）
- [ ] Module4: 多模态Material模型升级 + 素材详情页重构（视觉/技法/故事/关联四层）
- [ ] CreationChainView 创作链动画组件
- [ ] 版本管理快照功能

### Milestone 4：传承人档案+打磨（第10-12天）

- [ ] Module6: 传承人详情页重构（口述史/技法视频/徽章）
- [ ] 全局AI建议气泡组件
- [ ] 离线降级策略实现
- [ ] 全流程打磨与Bug修复

---

## 七、不做清单（明确边界）

- 不做3D非遗物品展示（非遗新韵路径，与共创定位冲突）
- 不做古籍AI对话（智读古籍路径）
- 不做汉服拍照识别（识蕴路径）
- 不做社交社区/动态/评论（保持"创作平台"定位，不做社交媒体）
- 不做区块链存证（P2规划，v2.0不做）
- 不做实物定制对接（P2规划，v2.0不做）
- 不做拼豆/泛手工设计（与非遗无关）

---

## 八、竞品差异化总结

| 维度 | 竞品现状 | FolkWeave v2.0 |
|------|---------|----------------|
| 用户参与 | 输入→AI生成（剪纸奇缘）、固定剧本体验（遗境探秘） | 传承人+用户+AI三方共创，AI作为协作者而非替代者 |
| 非遗深度 | 表面图案应用（剪纸奇缘）、游戏化包装（AI英歌舞） | 知识图谱驱动的深层关联——不只是看到图案，而是理解背后的技法/传承/寓意 |
| 情感连接 | 偶的江湖的非遗×情绪管理 | 系统化的情绪入口，让非遗成为用户表达自我的工具 |
| 壁垒 | 通用AI能力套壳（剪纸奇缘）、无传承人资源 | 传承人认证体系+独家纹样数据+知识图谱三重壁垒 |
| 壁垒 | 通用AI能力套壳 | 传承人认证体系+独家纹样数据+知识图谱三重壁垒 |

---

**文档版本**：v1.0
**编写日期**：2026-07-06
**基础数据**：363个高质量作品威胁度分析 + 113项深挖拆解 + 竞品聚类五大弱点分析 + 7月5-6日快速威胁扫描
*（内容由AI生成，仅供参考）*
