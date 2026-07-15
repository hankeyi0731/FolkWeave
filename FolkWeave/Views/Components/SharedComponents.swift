import SwiftUI

/// 传承人认证徽章
struct ArtisanBadge: View {
    let artisan: Artisan
    var showLevel: Bool = true
    var size: CGFloat = 16
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: artisan.level.iconName)
                .font(.system(size: size))
                .foregroundStyle(Color.fromName(artisan.level.badgeColor))
            
            if showLevel && artisan.level != .uncertified {
                Text(artisan.level.rawValue)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.fromName(artisan.level.badgeColor))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(
                        Color.fromName(artisan.level.badgeColor).opacity(0.15),
                        in: Capsule()
                    )
            }
            
            if artisan.isVerified {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: size * 0.75))
                    .foregroundStyle(.blue)
            }
        }
    }
}

/// 状态标签
struct StatusBadge: View {
    let status: TaskStatus
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: status.iconName)
                .font(.caption2)
            Text(status.rawValue)
                .font(.caption2)
                .fontWeight(.medium)
        }
        .foregroundStyle(Color.fromName(status.color))
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(
            Color.fromName(status.color).opacity(0.12),
            in: Capsule()
        )
    }
}

/// 非遗类别卡片
struct CategoryCard: View {
    let category: HeritageCategory
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: category.icon)
                .font(.system(size: 28))
                .foregroundStyle(Color.fromName(category.color))
                .frame(width: 56, height: 56)
                .background(
                    Color.fromName(category.color).opacity(0.1),
                    in: Circle()
                )
            
            Text(category.name)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(Color.folkDark)
            
            Text("\(category.workCount)件")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
    }
}

/// 任务卡片
struct TaskCard: View {
    let task: CoCreationTask
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 顶部：传承人信息 + 状态
            HStack {
                Image(systemName: task.artisan.avatar)
                    .font(.title3)
                    .foregroundStyle(Color.folkPrimary)
                    .frame(width: 36, height: 36)
                    .background(Color.folkPrimary.opacity(0.1), in: Circle())
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Text(task.artisan.name)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        if task.artisan.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.caption2)
                                .foregroundStyle(.blue)
                        }
                    }
                    Text(task.artisan.specialty)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                StatusBadge(status: task.status)
            }
            
            // 标题
            Text(task.title)
                .font(.headline)
                .foregroundStyle(Color.folkDark)
                .lineLimit(2)
            
            // 描述
            Text(task.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            // 底部信息
            HStack {
                // 类别标签
                Label(task.category.name, systemImage: task.category.icon)
                    .font(.caption)
                    .foregroundStyle(Color.fromName(task.category.color))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.fromName(task.category.color).opacity(0.1), in: Capsule())
                
                Spacer()
                
                // 提交数
                Label("\(task.submissionCount)份方案", systemImage: "doc.text")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                // 截止日期
                if task.status == .open {
                    Label("剩\(task.daysRemaining)天", systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(task.daysRemaining <= 5 ? .red : .secondary)
                }
            }
            
            // 奖励
            if let reward = task.rewardDescription {
                HStack(spacing: 4) {
                    Image(systemName: "gift.fill")
                        .font(.caption)
                        .foregroundStyle(Color.folkSecondary)
                    Text(reward)
                        .font(.caption)
                        .foregroundStyle(Color.folkSecondary)
                        .lineLimit(1)
                }
            }
        }
        .padding(FolkTheme.cardPadding)
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }
}

/// 作品卡片
struct WorkCard: View {
    let work: CoCreationWork
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // 封面
            ZStack(alignment: .topTrailing) {
                Image(systemName: work.coverImage)
                    .font(.system(size: 40))
                    .foregroundStyle(Color.fromName(work.category.color).opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .frame(height: 160)
                    .background(
                        LinearGradient(
                            colors: [Color.fromName(work.category.color).opacity(0.08), Color.fromName(work.category.color).opacity(0.15)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius)
                    )
                
                if work.isApproved {
                    Label("传承人认可", systemImage: "checkmark.seal.fill")
                        .font(.caption2)
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.green.opacity(0.9), in: Capsule())
                        .padding(8)
                }
            }
            
            // 标题
            Text(work.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(Color.folkDark)
                .lineLimit(1)
            
            // 创作链简要
            HStack(spacing: 6) {
                ForEach(Array(work.creationChain.prefix(3).enumerated()), id: \.element.id) { index, node in
                    if index > 0 {
                        Image(systemName: "arrow.right")
                            .font(.system(size: 8))
                            .foregroundStyle(.tertiary)
                    }
                    Text(node.contributorName)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            
            // 底部统计
            HStack {
                Label("\(work.likeCount)", systemImage: "heart")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Spacer()
                
                Label("\(work.viewCount)", systemImage: "eye")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .shadow(color: .black.opacity(0.05), radius: 6, y: 2)
    }
}

/// 章节标题
struct SectionHeader: View {
    let title: String
    var action: (() -> Void)? = nil
    var actionTitle: String = "查看全部"
    
    var body: some View {
        HStack {
            Text(title)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundStyle(Color.folkDark)
            
            Spacer()
            
            if let action {
                Button(action: action) {
                    HStack(spacing: 4) {
                        Text(actionTitle)
                            .font(.subheadline)
                        Image(systemName: "chevron.right")
                            .font(.caption)
                    }
                    .foregroundStyle(Color.folkPrimary)
                }
            }
        }
    }
}

/// 创作链节点视图
struct CreationChainView: View {
    let nodes: [CreationChainNode]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(Array(nodes.enumerated()), id: \.element.id) { index, node in
                HStack(alignment: .top, spacing: 12) {
                    // 时间线
                    VStack(spacing: 0) {
                        Circle()
                            .fill(roleColor(node.contributorRole))
                            .frame(width: 12, height: 12)
                        
                        if index < nodes.count - 1 {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 2)
                                .frame(maxHeight: .infinity)
                        }
                    }
                    .frame(width: 12)
                    
                    // 内容
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(node.title)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                            
                            Text(node.contributorRole)
                                .font(.caption2)
                                .foregroundStyle(roleColor(node.contributorRole))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(roleColor(node.contributorRole).opacity(0.12), in: Capsule())
                        }
                        
                        Text(node.contributorName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        
                        Text(node.description)
                            .font(.caption)
                            .foregroundStyle(.tertiary)
                            .lineLimit(2)
                        
                        Text(node.timestamp, style: .date)
                            .font(.caption2)
                            .foregroundStyle(.quaternary)
                    }
                    .padding(.bottom, index < nodes.count - 1 ? 16 : 0)
                }
            }
        }
    }
    
    private func roleColor(_ role: String) -> Color {
        switch role {
        case "传承人": return Color.folkPrimary
        case "设计师": return Color.folkAccent
        case "AI辅助": return Color.folkSecondary
        default: return .gray
        }
    }
}
