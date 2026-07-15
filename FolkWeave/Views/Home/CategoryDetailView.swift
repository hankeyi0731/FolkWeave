import SwiftUI

/// 分类详情页
struct CategoryDetailView: View {
    let category: HeritageCategory
    @Environment(AppStore.self) private var store
    
    private var relatedTasks: [CoCreationTask] {
        store.tasks.filter { $0.category.id == category.id }
    }
    
    private var relatedWorks: [CoCreationWork] {
        store.works.filter { $0.category.id == category.id }
    }
    
    private var relatedArtisans: [Artisan] {
        store.artisans.filter { $0.specialty.contains(category.name) || category.name.contains($0.specialty.prefix(2)) }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 头部
                categoryHeader
                
                // 传承人
                if !relatedArtisans.isEmpty {
                    artisansSection
                }
                
                // 共创任务
                if !relatedTasks.isEmpty {
                    tasksSection
                }
                
                // 共创作品
                if !relatedWorks.isEmpty {
                    worksSection
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .background(Color.folkBackground)
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var categoryHeader: some View {
        VStack(spacing: 12) {
            Image(systemName: category.icon)
                .font(.system(size: 48))
                .foregroundStyle(Color.fromName(category.color))
                .frame(width: 80, height: 80)
                .background(Color.fromName(category.color).opacity(0.12), in: Circle())
            
            Text(category.name)
                .font(.title2)
                .fontWeight(.bold)
            
            Text(category.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text("\(category.workCount)件相关作品")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
    }
    
    private var artisansSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "传承人")
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(relatedArtisans) { artisan in
                        VStack(spacing: 8) {
                            Image(systemName: artisan.avatar)
                                .font(.title)
                                .foregroundStyle(Color.folkPrimary)
                                .frame(width: 56, height: 56)
                                .background(Color.folkPrimary.opacity(0.1), in: Circle())
                            
                            Text(artisan.name)
                                .font(.caption)
                                .fontWeight(.medium)
                            
                            ArtisanBadge(artisan: artisan, size: 12)
                        }
                        .padding(12)
                        .background(.white, in: RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
    }
    
    private var tasksSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "相关共创任务")
            
            ForEach(relatedTasks) { task in
                NavigationLink(value: task) {
                    TaskCard(task: task)
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    private var worksSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "共创作品")
            
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                ForEach(relatedWorks) { work in
                    NavigationLink(value: work) {
                        WorkCard(work: work)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
