import SwiftUI

// MARK: - 知识图谱卡片组件
/// 展示与当前作品/纹样相关的知识图谱节点，支持横向滚动和点击跳转
struct KnowledgeGraphCard: View {
    let title: String
    let nodes: [KnowledgeNode]
    let onNodeTap: ((KnowledgeNode) -> Void)?
    
    // 初始化方法
    init(title: String, nodes: [KnowledgeNode], onNodeTap: ((KnowledgeNode) -> Void)? = nil) {
        self.title = title
        self.nodes = nodes
        self.onNodeTap = onNodeTap
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 标题行
            HStack {
                Image(systemName: "point.3.connected.trianglepath.dotted")
                    .font(.caption)
                    .foregroundStyle(Color.folkAccent)
                
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                if nodes.count > 3 {
                    Text("共\(nodes.count)个关联")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            
            // 横向滚动节点列表
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(nodes) { node in
                        KnowledgeNodeView(node: node) {
                            onNodeTap?(node)
                        }
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: FolkTheme.cornerRadius)
                .fill(Color.folkBackground)
        )
    }
}

// MARK: - 知识图谱节点视图
/// 单个知识图谱节点的展示视图
struct KnowledgeNodeView: View {
    let node: KnowledgeNode
    let onTap: () -> Void
    
    var body: some View {
        Button {
            onTap()
        } label: {
            VStack(spacing: 6) {
                // 节点图标
                Image(systemName: node.type.iconName)
                    .font(.title3)
                    .foregroundStyle(Color.fromName(node.type.colorName))
                    .frame(width: 44, height: 44)
                    .background(
                        Circle()
                            .fill(Color.fromName(node.type.colorName).opacity(0.15))
                    )
                
                // 节点标题
                Text(node.title)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.folkDark)
                    .lineLimit(1)
                
                // 节点副标题
                Text(node.subtitle)
                    .font(.system(size: 9))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(width: 72)
            .padding(.vertical, 8)
            .background(.white, in: RoundedRectangle(cornerRadius: 8))
            .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - 知识图谱预览卡片（用于作品详情页）
/// 简化版知识图谱卡片，展示与作品相关的传承人、技法、纹样等
struct KnowledgeGraphPreviewCard: View {
    @Environment(AppStore.self) private var store
    let work: CoCreationWork
    
    var body: some View {
        // 从知识图谱中获取相关节点
        let relatedNodes = getRelatedNodes()
        
        if !relatedNodes.isEmpty {
            KnowledgeGraphCard(
                title: "知识图谱",
                nodes: relatedNodes
            ) { node in
                // 点击节点的处理（可以跳转到详情页）
                print("点击了知识图谱节点: \(node.title)")
            }
        }
    }
    
    // 获取与作品相关的知识图谱节点
    private func getRelatedNodes() -> [KnowledgeNode] {
        var nodes: [KnowledgeNode] = []
        
        // 添加传承人节点
        let artisanNode = KnowledgeNode(
            type: .artisan,
            title: work.artisan.name,
            subtitle: "\(work.artisan.specialty)传承人",
            targetID: work.artisan.id
        )
        nodes.append(artisanNode)
        
        // 添加非遗项目节点
        let heritageNode = KnowledgeNode(
            type: .heritage,
            title: work.category.name,
            subtitle: "非遗项目",
            targetID: work.category.id
        )
        nodes.append(heritageNode)
        
        // 从知识图谱中查找更多相关节点
        let graph = store.knowledgeGraph
        let heritageNodes = graph.nodes.filter { $0.type == .heritage && $0.title == work.category.name }
        
        for heritageNode in heritageNodes {
            // 查找相关的技法节点
            let relatedTechniques = graph.relatedNodes(for: heritageNode.id).filter { $0.type == .technique }
            nodes.append(contentsOf: relatedTechniques.prefix(2))
            
            // 查找相关的纹样节点
            let relatedPatterns = graph.relatedNodes(for: heritageNode.id).filter { $0.type == .pattern }
            nodes.append(contentsOf: relatedPatterns.prefix(2))
        }
        
        // 去重并限制数量
        let uniqueNodes = Array(Set(nodes.map { $0.id }).compactMap { id in nodes.first { $0.id == id } })
        return Array(uniqueNodes.prefix(6))
    }
}

#Preview {
    VStack {
        KnowledgeGraphCard(
            title: "相关传承",
            nodes: [
                KnowledgeNode(type: .artisan, title: "张秀英", subtitle: "苏绣传承人", targetID: "1"),
                KnowledgeNode(type: .technique, title: "双面绣", subtitle: "核心技法", targetID: "2"),
                KnowledgeNode(type: .pattern, title: "牡丹纹", subtitle: "经典纹样", targetID: "3"),
                KnowledgeNode(type: .region, title: "苏州", subtitle: "发源地", targetID: "4")
            ]
        )
    }
    .padding()
    .environment(AppStore())
}
