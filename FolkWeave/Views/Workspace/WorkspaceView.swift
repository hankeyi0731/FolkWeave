import SwiftUI

struct WorkspaceView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedMaterialType: MaterialType = .pattern
    @State private var selectedCarrier: Carrier = .tote
    @State private var selectedMaterial: MaterialItem? = nil
    @State private var showAITools = false
    @State private var showUploadSheet = false
    
    // v2.0: AI功能状态
    @State private var aiAdviceText: String? = nil
    @State private var showAIBubble: Bool = false
    @State private var isProcessingAI: Bool = false
    @State private var extractedPattern: AIExtractedPattern? = nil
    @State private var styleTransferResult: String? = nil
    @State private var colorSuggestions: [PatternColor] = []
    @State private var patternAnalysis: String? = nil
    
    // v2.1: 图片上传状态
    @State private var uploadedImage: UIImage? = nil
    @State private var isUploadingImage = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                toolBar
                
                HStack(spacing: 0) {
                    materialPanel
                        .frame(width: 120)
                    
                    canvasArea
                        .frame(maxWidth: .infinity)
                    
                    aiPanel
                        .frame(width: 160)
                }
                
                if showAIBubble, let advice = aiAdviceText {
                    AIAdvisorBubble(
                        advice: advice,
                        onAccept: {
                            store.saveCreationSnapshot(trigger: .aiSuggestion, aiSuggestion: advice)
                            withAnimation { showAIBubble = false }
                        },
                        onDismiss: {
                            withAnimation { showAIBubble = false }
                        }
                    )
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
                
                carrierBar
            }
            .background(Color.folkBackground)
            .navigationTitle("创作工作台")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showUploadSheet = true
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // 导出
                    } label: {
                        Image(systemName: "square.and.arrow.up.on.square")
                    }
                }
            }
            .sheet(isPresented: $showUploadSheet) {
                UploadWorkSheet(uploadedImage: $uploadedImage, isUploading: $isUploadingImage)
            }
        }
    }
    
    // MARK: - 工具栏
    private var toolBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ToolButton(icon: "arrow.uturn.backward", label: "撤销")
                ToolButton(icon: "arrow.uturn.forward", label: "重做")
                Divider().frame(height: 24)
                ToolButton(icon: "textformat", label: "文字")
                ToolButton(icon: "square.on.circle", label: "图层")
                ToolButton(icon: "slider.horizontal.3", label: "调整")
                ToolButton(icon: "wand.and.stars", label: "AI工具") {
                    showAITools.toggle()
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(.white.opacity(0.9))
    }
    
    // MARK: - 素材面板
    private var materialPanel: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(MaterialType.allCases, id: \.rawValue) { type in
                        Button {
                            selectedMaterialType = type
                        } label: {
                            VStack(spacing: 2) {
                                Image(systemName: type.iconName)
                                    .font(.caption)
                                Text(type.rawValue)
                                    .font(.system(size: 9))
                            }
                            .foregroundStyle(selectedMaterialType == type ? .white : .secondary)
                            .frame(width: 48, height: 40)
                            .background(
                                selectedMaterialType == type ? Color.folkPrimary : Color.clear,
                                in: RoundedRectangle(cornerRadius: 6)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 8)
            }
            
            Divider()
            
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(filteredMaterials) { material in
                        Button {
                            selectedMaterial = material
                        } label: {
                            VStack(spacing: 4) {
                                Image(systemName: material.preview)
                                    .font(.title3)
                                    .foregroundStyle(Color.fromName(material.category.color).opacity(0.7))
                                    .frame(width: 60, height: 60)
                                    .background(
                                        Color.fromName(material.category.color).opacity(0.08),
                                        in: RoundedRectangle(cornerRadius: 6)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 6)
                                            .stroke(selectedMaterial?.id == material.id ? Color.folkPrimary : .clear, lineWidth: 2)
                                    )
                                
                                Text(material.name)
                                    .font(.system(size: 9))
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(8)
            }
        }
        .background(.white.opacity(0.95))
    }
    
    private var filteredMaterials: [MaterialItem] {
        store.materialPacks.flatMap { $0.materials }.filter { $0.type == selectedMaterialType }
    }
    
    // MARK: - 画布区域（增强版：支持真实图片预览）
    private var canvasArea: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
                .padding(12)
            
            VStack(spacing: 12) {
                // 如果有上传的图片，显示图片预览
                if let image = uploadedImage {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxHeight: 200)
                        .cornerRadius(8)
                    
                    Text("已上传图片")
                        .font(.caption)
                        .foregroundStyle(Color.folkPrimary)
                } else {
                    Image(systemName: selectedCarrier.icon)
                        .font(.system(size: 60))
                        .foregroundStyle(Color.fromName(selectedCarrier.color).opacity(0.4))
                    
                    Text(selectedCarrier.name)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                if let material = selectedMaterial {
                    VStack(spacing: 6) {
                        Image(systemName: material.preview)
                            .font(.title)
                            .foregroundStyle(Color.fromName(material.category.color))
                        Text("已应用: \(material.name)")
                            .font(.caption2)
                            .foregroundStyle(Color.folkPrimary)
                    }
                    .padding(.top, 8)
                }
            }
        }
    }
    
    // MARK: - AI辅助面板
    private var aiPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("AI助手", systemImage: "wand.and.stars")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(Color.folkDark)
                .padding(.horizontal, 8)
                .padding(.top, 8)
            
            ScrollView {
                VStack(spacing: 8) {
                    // 智能提取按钮 - 接通NetworkClient
                    AIActionButton(
                        icon: "sparkles",
                        title: "智能提取",
                        subtitle: isProcessingAI ? "处理中..." : "纹样识别",
                        isEnabled: (selectedMaterial != nil || uploadedImage != nil) && !isProcessingAI
                    ) {
                        handleSmartExtract()
                    }
                    
                    // 风格迁移按钮 - 接通NetworkClient
                    AIActionButton(
                        icon: "paintbrush.pointed.fill",
                        title: "风格迁移",
                        subtitle: styleTransferResult != nil ? "已完成" : "风格转换",
                        isEnabled: (selectedMaterial != nil || uploadedImage != nil) && !isProcessingAI
                    ) {
                        handleStyleTransfer()
                    }
                    
                    // 智能排版按钮 - 显示AI建议
                    AIActionButton(
                        icon: "rectangle.3.group.fill",
                        title: "智能排版",
                        subtitle: "自动布局",
                        isEnabled: (selectedMaterial != nil || uploadedImage != nil) && !isProcessingAI
                    ) {
                        handleSmartLayout()
                    }
                    
                    // 智能配色按钮 - 接通NetworkClient
                    AIActionButton(
                        icon: "eyedropper.full",
                        title: "智能配色",
                        subtitle: colorSuggestions.isEmpty ? "色彩方案" : "已生成",
                        isEnabled: (selectedMaterial != nil || uploadedImage != nil) && !isProcessingAI
                    ) {
                        handleSmartColor()
                    }
                    
                    // 纹样解析按钮 - 接通NetworkClient
                    AIActionButton(
                        icon: "text.magnifyingglass",
                        title: "纹样解析",
                        subtitle: patternAnalysis != nil ? "已解析" : "文化解读",
                        isEnabled: (selectedMaterial != nil || uploadedImage != nil) && !isProcessingAI
                    ) {
                        handlePatternAnalysis()
                    }
                }
                .padding(8)
            }
            
            if let pattern = extractedPattern {
                AIResultCard(
                    title: "提取完成",
                    content: "结构: \(pattern.structureTag.rawValue)\n置信度: \(pattern.confidenceText)",
                    icon: "checkmark.circle.fill",
                    color: .green
                )
                .padding(.horizontal, 8)
            }
            
            if !colorSuggestions.isEmpty {
                AIResultCard(
                    title: "配色建议",
                    content: colorSuggestions.map { "\($0.role): \($0.hex)" }.joined(separator: "\n"),
                    icon: "paintpalette.fill",
                    color: .blue
                )
                .padding(.horizontal, 8)
            }
            
            if let analysis = patternAnalysis {
                AIResultCard(
                    title: "纹样解析",
                    content: analysis,
                    icon: "doc.text.fill",
                    color: .orange
                )
                .padding(.horizontal, 8)
            }
        }
        .background(.white.opacity(0.95))
    }
    
    // MARK: - AI功能处理方法（增强版：使用NetworkClient）
    
    private func handleSmartExtract() {
        isProcessingAI = true
        extractedPattern = nil
        
        Task {
            do {
                let imageData = uploadedImage?.pngData() ?? Data()
                let pattern = try await NetworkClient.shared.extractPattern(imageData: imageData)
                
                withAnimation {
                    extractedPattern = pattern
                    isProcessingAI = false
                }
                
                showAIAdvice("建议将提取的纹样应用于\(selectedCarrier.name)，效果更佳")
            } catch {
                isProcessingAI = false
                showAIAdvice("提取失败，请重试")
            }
        }
    }
    
    private func handleStyleTransfer() {
        isProcessingAI = true
        styleTransferResult = nil
        
        Task {
            do {
                let imageData = uploadedImage?.pngData() ?? Data()
                let result = try await NetworkClient.shared.styleTransfer(imageData: imageData, styleType: "传统")
                
                withAnimation {
                    styleTransferResult = result
                    isProcessingAI = false
                }
                
                showAIAdvice("风格迁移完成！建议调整密集度以获得更好效果")
            } catch {
                isProcessingAI = false
                showAIAdvice("风格迁移失败，请重试")
            }
        }
    }
    
    private func handleSmartLayout() {
        showAIAdvice("建议采用居中对称布局，更符合传统审美")
    }
    
    private func handleSmartColor() {
        isProcessingAI = true
        colorSuggestions = []
        
        Task {
            do {
                let imageData = uploadedImage?.pngData() ?? Data()
                let suggestions = try await NetworkClient.shared.generateColorPalette(imageData: imageData)
                
                withAnimation {
                    colorSuggestions = suggestions
                    isProcessingAI = false
                }
                
                showAIAdvice("已生成配色方案，建议尝试传统配色")
            } catch {
                isProcessingAI = false
                showAIAdvice("配色生成失败，请重试")
            }
        }
    }
    
    private func handlePatternAnalysis() {
        isProcessingAI = true
        patternAnalysis = nil
        
        Task {
            do {
                let imageData = uploadedImage?.pngData() ?? Data()
                let analysis = try await NetworkClient.shared.analyzePattern(imageData: imageData)
                
                withAnimation {
                    patternAnalysis = analysis
                    isProcessingAI = false
                }
            } catch {
                isProcessingAI = false
                showAIAdvice("解析失败，请重试")
            }
        }
    }
    
    private func showAIAdvice(_ advice: String) {
        withAnimation {
            aiAdviceText = advice
            showAIBubble = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            withAnimation {
                showAIBubble = false
            }
        }
    }
    
    // MARK: - 载体选择栏
    private var carrierBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Carrier.all) { carrier in
                    Button {
                        selectedCarrier = carrier
                    } label: {
                        let isSelected = selectedCarrier == carrier
                        VStack(spacing: 4) {
                            Image(systemName: carrier.icon)
                                .font(.title3)
                                .foregroundStyle(isSelected ? AnyShapeStyle(Color.folkPrimary) : AnyShapeStyle(.secondary))
                            Text(carrier.name)
                                .font(.system(size: 10))
                                .foregroundStyle(isSelected ? AnyShapeStyle(Color.folkPrimary) : AnyShapeStyle(.secondary))
                        }
                        .frame(width: 56, height: 56)
                        .background(
                            isSelected ? Color.folkPrimary.opacity(0.1) : Color.gray.opacity(0.05),
                            in: RoundedRectangle(cornerRadius: 8)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(.white.opacity(0.95))
    }
}

/// 载体类型
struct Carrier: Identifiable, Equatable {
    let id: String
    let name: String
    let icon: String
    let color: String
    
    static let tote = Carrier(id: "tote", name: "帆布包", icon: "bag.fill", color: "WeaveGold")
    static let tshirt = Carrier(id: "tshirt", name: "T恤", icon: "tshirt.fill", color: "CeramicBlue")
    static let phoneCase = Carrier(id: "phonecase", name: "手机壳", icon: "iphone", color: "SilverGray")
    static let mug = Carrier(id: "mug", name: "马克杯", icon: "mug.fill", color: "EmbroideryRed")
    static let scarf = Carrier(id: "scarf", name: "丝巾", icon: "rectangle.portrait", color: "PaperCutRed")
    static let cushion = Carrier(id: "cushion", name: "靠垫", icon: "square.fill", color: "WoodBrown")
    static let poster = Carrier(id: "poster", name: "海报", icon: "doc.richtext", color: "DyeIndigo")
    static let lamp = Carrier(id: "lamp", name: "台灯", icon: "lamp.table.fill", color: "WeaveGold")
    
    static let all: [Carrier] = [.tote, .tshirt, .phoneCase, .mug, .scarf, .cushion, .poster, .lamp]
}

/// 工具按钮
struct ToolButton: View {
    let icon: String
    let label: String
    var action: (() -> Void)? = nil
    
    var body: some View {
        Button {
            action?()
        } label: {
            VStack(spacing: 2) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                Text(label)
                    .font(.system(size: 10))
            }
            .foregroundStyle(Color.folkDark)
        }
        .buttonStyle(.plain)
    }
}

/// AI功能按钮
struct AIActionButton: View {
    let icon: String
    let title: String
    let subtitle: String
    var isEnabled: Bool = true
    var action: () -> Void = {}
    
    var body: some View {
        Button {
            if isEnabled {
                action()
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundStyle(isEnabled ? Color.folkAccent : .gray.opacity(0.5))
                    .frame(width: 28, height: 28)
                    .background(
                        isEnabled ? Color.folkAccent.opacity(0.1) : Color.gray.opacity(0.05),
                        in: RoundedRectangle(cornerRadius: 6)
                    )
                
                VStack(alignment: .leading, spacing: 1) {
                    Text(title)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(isEnabled ? Color.folkDark : .gray.opacity(0.5))
                    Text(subtitle)
                        .font(.system(size: 9))
                        .foregroundStyle(isEnabled ? Color.secondary : Color.gray.opacity(0.4))
                }
                
                Spacer()
            }
            .padding(8)
            .background(
                isEnabled ? Color.gray.opacity(0.04) : Color.gray.opacity(0.02),
                in: RoundedRectangle(cornerRadius: 8)
            )
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}

/// AI建议气泡
struct AIAdvisorBubble: View {
    let advice: String
    let onAccept: () -> Void
    let onDismiss: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "sparkles")
                    .font(.caption)
                    .foregroundStyle(Color.folkAccent)
                
                Text(advice)
                    .font(.caption)
                    .foregroundStyle(Color.folkDark)
                    .lineLimit(3)
                
                Spacer()
            }
            
            HStack(spacing: 12) {
                Button {
                    onDismiss()
                } label: {
                    Text("忽略")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Button {
                    onAccept()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark")
                            .font(.system(size: 10))
                        Text("采纳")
                            .font(.caption2)
                            .fontWeight(.medium)
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(Color.folkAccent, in: Capsule())
                }
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.folkAccent.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.folkAccent.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}

/// AI结果卡片
struct AIResultCard: View {
    let title: String
    let content: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundStyle(color)
                
                Text(title)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.folkDark)
            }
            
            Text(content)
                .font(.system(size: 9))
                .foregroundStyle(.secondary)
                .lineLimit(5)
        }
        .padding(8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.05), in: RoundedRectangle(cornerRadius: 8))
    }
}

/// 上传作品表单（增强版：支持图片预览）
struct UploadWorkSheet: View {
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Binding var uploadedImage: UIImage?
    @Binding var isUploading: Bool
    @State private var title = ""
    @State private var description = ""
    @State private var selectedCategory: HeritageCategory = HeritageCategory.all[0]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("作品信息") {
                    TextField("作品名称", text: $title)
                    TextField("作品描述", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                    
                    Picker("非遗类别", selection: $selectedCategory) {
                        ForEach(HeritageCategory.all) { category in
                            Label(category.name, systemImage: category.icon).tag(category)
                        }
                    }
                }
                
                Section("上传图片") {
                    // 图片预览区域
                    if let image = uploadedImage {
                        Image(uiImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxHeight: 150)
                            .cornerRadius(8)
                        
                        Button {
                            uploadedImage = nil
                        } label: {
                            Label("移除图片", systemImage: "trash")
                                .foregroundStyle(.red)
                        }
                    }
                    
                    Button {
                        // 选择图片（模拟）
                        Task {
                            isUploading = true
                            try await Task.sleep(nanoseconds: 500_000_000)
                            uploadedImage = UIImage(named: "sample_pattern") ?? UIImage(systemName: "photo.art.frame")?.withTintColor(.systemRed)
                            isUploading = false
                        }
                    } label: {
                        if isUploading {
                            HStack(spacing: 8) {
                                ProgressView()
                                    .scaleEffect(0.8)
                                Text("上传中...")
                            }
                        } else {
                            Label("选择作品照片", systemImage: "photo.badge.plus")
                        }
                    }
                    
                    Button {
                        // AI提取
                        if let image = uploadedImage {
                            Task {
                                isUploading = true
                                do {
                                    let imageData = image.pngData() ?? Data()
                                    let pattern = try await NetworkClient.shared.extractPattern(imageData: imageData)
                                    store.extractedPatterns.append(pattern)
                                    dismiss()
                                } catch {
                                    print("AI提取失败: \(error)")
                                }
                                isUploading = false
                            }
                        }
                    } label: {
                        Label("AI提取纹样素材", systemImage: "wand.and.stars")
                            .foregroundStyle(Color.folkAccent)
                    }
                    .disabled(uploadedImage == nil)
                }
                
                Section {
                    Button("上传") {
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
            .navigationTitle("上传作品")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    WorkspaceView()
        .environment(AppStore())
}