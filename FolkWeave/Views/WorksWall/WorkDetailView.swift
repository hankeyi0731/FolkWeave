import SwiftUI

struct WorkDetailView: View {
    let work: CoCreationWork
    @Environment(AppStore.self) private var store
    @State private var isLiked = false
    @State private var selectedImageIndex = 0
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 图片轮播
                imageGallery
                
                // 基本信息
                infoSection
                
                // 传承人信息
                artisanSection
                
                // 设计师信息
                designerSection
                
                // 创作链溯源
                creationChainSection
                
                // v2.0: 知识图谱卡片
                knowledgeGraphSection
                
                // 作品描述
                descriptionSection
            }
            .padding(.bottom, 80)
        }
        .background(Color.folkBackground)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            bottomBar
        }
    }
    
    // MARK: - 图片轮播
    private var imageGallery: some View {
        TabView(selection: $selectedImageIndex) {
            ForEach(Array(work.galleryImages.enumerated()), id: \.offset) { index, image in
                Image(systemName: image)
                    .font(.system(size: 60))
                    .foregroundStyle(Color.fromName(work.category.color).opacity(0.5))
                    .frame(maxWidth: .infinity)
                    .frame(height: 300)
                    .background(
                        LinearGradient(
                            colors: [Color.fromName(work.category.color).opacity(0.08), Color.fromName(work.category.color).opacity(0.15)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .frame(height: 300)
    }
    
    // MARK: - 基本信息
    private var infoSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                if work.isApproved {
                    Label("传承人认可", systemImage: "checkmark.seal.fill")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(.green)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.green.opacity(0.1), in: Capsule())
                }
                
                Label(work.category.name, systemImage: work.category.icon)
                    .font(.caption)
                    .foregroundStyle(Color.fromName(work.category.color))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.fromName(work.category.color).opacity(0.1), in: Capsule())
            }
            
            Text(work.title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Color.folkDark)
            
            HStack(spacing: 16) {
                Label("\(work.likeCount) 赞", systemImage: "heart")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Label("\(work.viewCount) 浏览", systemImage: "eye")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Text(work.createdAt, style: .date)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.horizontal)
    }
    
    // MARK: - 传承人信息
    private var artisanSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("非遗传承人", systemImage: "person.crop.circle.badge.checkmark")
                .font(.headline)
                .foregroundStyle(Color.folkDark)
            
            HStack(spacing: 12) {
                Image(systemName: work.artisan.avatar)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(Color.folkPrimary, in: Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text(work.artisan.name)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        ArtisanBadge(artisan: work.artisan, size: 12)
                    }
                    Text("\(work.artisan.specialty) · \(work.artisan.region) · 从艺\(work.artisan.yearsOfExperience)年")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Button("关注") {}
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Color.folkPrimary.opacity(0.1), in: Capsule())
                    .foregroundStyle(Color.folkPrimary)
            }
            .padding()
            .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        }
        .padding(.horizontal)
    }
    
    // MARK: - 设计师信息
    private var designerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("创作者", systemImage: "paintbrush.pointed.fill")
                .font(.headline)
                .foregroundStyle(Color.folkDark)
            
            HStack(spacing: 12) {
                Image(systemName: work.designer.avatar)
                    .font(.title2)
                    .foregroundStyle(Color.folkAccent)
                    .frame(width: 48, height: 48)
                    .background(Color.folkAccent.opacity(0.1), in: Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(work.designer.name)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    Text("\(work.designer.specialty) · \(work.designer.workCount)件作品")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
            }
            .padding()
            .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        }
        .padding(.horizontal)
    }
    
    // MARK: - 创作链
    private var creationChainSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("创作链溯源", systemImage: "link.circle.fill")
                .font(.headline)
                .foregroundStyle(Color.folkDark)
            
            Text("完整记录从原始非遗到共创作品的全过程")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            CreationChainView(nodes: work.creationChain)
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .padding(.horizontal)
    }
    
    // MARK: - 知识图谱
    private var knowledgeGraphSection: some View {
        KnowledgeGraphPreviewCard(work: work)
            .padding(.horizontal)
    }
    
    // MARK: - 作品描述
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("作品介绍", systemImage: "doc.text")
                .font(.headline)
                .foregroundStyle(Color.folkDark)
            
            Text(work.description)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .lineSpacing(4)
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
        .padding(.horizontal)
    }
    
    // MARK: - 底部操作栏
    private var bottomBar: some View {
        HStack(spacing: 12) {
            Button {
                isLiked.toggle()
            } label: {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .font(.title3)
                    .foregroundStyle(isLiked ? .red : .secondary)
                    .frame(width: 48, height: 48)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
            }
            
            Button {
                // 分享
            } label: {
                Image(systemName: "square.and.arrow.up")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .frame(width: 48, height: 48)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
            }
            
            Button {
                // 使用素材创作
            } label: {
                Label("基于此创作", systemImage: "pencil.and.ruler")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.folkPrimary, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(.ultraThinMaterial)
    }
}

#Preview {
    NavigationStack {
        WorkDetailView(work: MockData.works[0])
    }
    .environment(AppStore())
}
