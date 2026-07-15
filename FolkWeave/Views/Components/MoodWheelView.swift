import SwiftUI

// MARK: - 情绪轮盘组件
/// 圆形情绪选择器，8个情绪选项均匀分布在圆周上
struct MoodWheelView: View {
    @Binding var selectedMood: MoodType?
    let onMoodSelected: (MoodType) -> Void
    
    @State private var rotationAngle: Double = 0
    
    var body: some View {
        GeometryReader { geometry in
            let size = min(geometry.size.width, geometry.size.height)
            let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
            let radius = size / 2 - 40
            
            ZStack {
                // 中心装饰圆
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.folkPrimary.opacity(0.1), Color.folkPrimary.opacity(0.05)],
                            center: .center,
                            startRadius: 0,
                            endRadius: radius
                        )
                    )
                    .frame(width: radius * 2, height: radius * 2)
                    .position(center)
                
                // 中心文字
                VStack(spacing: 4) {
                    Image(systemName: "heart.circle.fill")
                        .font(.system(size: 32))
                        .foregroundStyle(Color.folkPrimary)
                    
                    Text("选择心情")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.folkDark)
                }
                .position(center)
                
                // 8个情绪选项
                ForEach(Array(MoodType.allCases.enumerated()), id: \.element) { index, mood in
                    let angle = Angle.degrees(Double(index) / Double(MoodType.allCases.count) * 360 - 90)
                    let x = center.x + radius * cos(angle.radians)
                    let y = center.y + radius * sin(angle.radians)
                    
                    MoodOptionButton(
                        mood: mood,
                        isSelected: selectedMood == mood
                    ) {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            selectedMood = mood
                            onMoodSelected(mood)
                        }
                    }
                    .position(x: x, y: y)
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

// MARK: - 情绪选项按钮
/// 单个情绪选项按钮
struct MoodOptionButton: View {
    let mood: MoodType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                // 情绪图标
                Image(systemName: mood.iconName)
                    .font(.system(size: 24))
                    .foregroundStyle(isSelected ? .white : Color.fromName(mood.colorName))
                    .frame(width: 48, height: 48)
                    .background(
                        Circle()
                            .fill(isSelected ? Color.fromName(mood.colorName) : Color.fromName(mood.colorName).opacity(0.15))
                    )
                    .shadow(color: isSelected ? Color.fromName(mood.colorName).opacity(0.4) : .clear, radius: 8, y: 2)
                
                // 情绪名称
                Text(mood.rawValue)
                    .font(.caption2)
                    .fontWeight(isSelected ? .bold : .medium)
                    .foregroundStyle(isSelected ? .white : Color.folkDark)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(
                        Capsule()
                            .fill(isSelected ? Color.fromName(mood.colorName) : Color.clear)
                    )
            }
        }
        .buttonStyle(.plain)
        .scaleEffect(isSelected ? 1.1 : 1.0)
    }
}

// MARK: - 情绪入口卡片
/// 首页顶部的情绪入口卡片
struct MoodEntryCard: View {
    @Environment(AppStore.self) private var store
    @State private var showMoodWheel = false
    @State private var selectedMood: MoodType? = nil
    
    var body: some View {
        VStack(spacing: 12) {
            // 标题行
            HStack {
                Image(systemName: "heart.circle.fill")
                    .font(.title2)
                    .foregroundStyle(Color.folkPrimary)
                
                Text("今天心情怎么样？")
                    .font(.headline)
                    .foregroundStyle(Color.folkDark)
                
                Spacer()
                
                if let match = store.currentMoodMatch {
                    Button("查看匹配") {
                        showMoodWheel = true
                    }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.folkPrimary)
                }
            }
            
            // 情绪快速选择（横向滚动）
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(MoodType.allCases) { mood in
                        Button {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                selectedMood = mood
                                store.matchMoodToPattern(mood)
                            }
                        } label: {
                            VStack(spacing: 4) {
                                Image(systemName: mood.iconName)
                                    .font(.title3)
                                    .foregroundStyle(selectedMood == mood ? .white : Color.fromName(mood.colorName))
                                    .frame(width: 44, height: 44)
                                    .background(
                                        Circle()
                                            .fill(selectedMood == mood ? Color.fromName(mood.colorName) : Color.fromName(mood.colorName).opacity(0.15))
                                    )
                                
                                Text(mood.rawValue)
                                    .font(.caption2)
                                    .foregroundStyle(selectedMood == mood ? .white : Color.folkDark)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            
            // 匹配结果展示
            if let match = store.currentMoodMatch {
                MoodMatchResultCard(match: match)
                    .transition(.asymmetric(
                        insertion: .move(edge: .bottom).combined(with: .opacity),
                        removal: .opacity
                    ))
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [Color.folkPrimary.opacity(0.05), Color.folkSecondary.opacity(0.05)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.folkPrimary.opacity(0.2), lineWidth: 1)
        )
        .sheet(isPresented: $showMoodWheel) {
            MoodWheelSheet(selectedMood: $selectedMood)
        }
    }
}

// MARK: - 情绪匹配结果卡片
/// 展示情绪匹配到的非遗纹样
struct MoodMatchResultCard: View {
    let match: MoodHeritageMatch
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: match.patternImage)
                    .font(.title2)
                    .foregroundStyle(Color.fromName(match.relatedCategory.color))
                    .frame(width: 48, height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.fromName(match.relatedCategory.color).opacity(0.15))
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(match.patternName)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.folkDark)
                    
                    Text(match.relatedCategory.name)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            
            Text(match.culturalMeaning)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            Text(match.creativePrompt)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundStyle(Color.folkPrimary)
                .padding(.top, 4)
        }
        .padding()
        .background(.white, in: RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - 情绪轮盘弹窗
/// 完整的情绪轮盘选择弹窗
struct MoodWheelSheet: View {
    @Binding var selectedMood: MoodType?
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // 情绪轮盘
                MoodWheelView(selectedMood: $selectedMood) { mood in
                    store.matchMoodToPattern(mood)
                }
                .frame(maxWidth: 320)
                .padding()
                
                // 匹配结果
                if let match = store.currentMoodMatch {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: match.mood.iconName)
                                .font(.title2)
                                .foregroundStyle(Color.fromName(match.mood.colorName))
                            
                            Text("\(match.mood.rawValue) · \(match.patternName)")
                                .font(.headline)
                                .foregroundStyle(Color.folkDark)
                        }
                        
                        Text(match.culturalMeaning)
                            .font(.subheadline)
                            .foregroundStyle(.primary)
                            .lineSpacing(4)
                        
                        Divider()
                        
                        Text(match.creativePrompt)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundStyle(Color.folkPrimary)
                        
                        Button {
                            // 跳转到创作工作台
                            dismiss()
                        } label: {
                            HStack {
                                Image(systemName: "paintbrush.pointed.fill")
                                Text("开始创作")
                            }
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.folkPrimary, in: RoundedRectangle(cornerRadius: 12))
                            .foregroundStyle(.white)
                        }
                    }
                    .padding()
                    .background(.white, in: RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.top)
            .background(Color.folkBackground)
            .navigationTitle("选择你的心情")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("关闭") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    MoodEntryCard()
        .environment(AppStore())
}
