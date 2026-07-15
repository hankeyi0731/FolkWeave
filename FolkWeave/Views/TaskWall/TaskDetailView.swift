import SwiftUI

struct TaskDetailView: View {
    let task: CoCreationTask
    @Environment(AppStore.self) private var store
    @State private var showSubmitSheet = false
    @State private var showClaimSuccess = false
    @State private var selectedTab = 0
    @State private var isClaiming = false
    @State private var showRejectionFeedback = false
    @State private var rejectionReason = ""
    @State private var selectedSubmissionIndex: Int?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                headerSection
                
                Picker("", selection: $selectedTab) {
                    Text("任务详情").tag(0)
                    Text("已提交方案 (\(task.submissionCount))").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                if selectedTab == 0 {
                    detailContent
                } else {
                    submissionsContent
                }
            }
            .padding(.bottom, 120)
        }
        .background(Color.folkBackground)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            bottomBar
        }
        .sheet(isPresented: $showSubmitSheet) {
            SubmitWorkSheet(task: task)
        }
        .sheet(isPresented: $showClaimSuccess) {
            claimSuccessSheet
        }
        .sheet(isPresented: $showRejectionFeedback) {
            rejectionFeedbackSheet
        }
    }
    
    // MARK: - 头部
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: task.artisan.avatar)
                    .font(.title)
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.folkPrimary, in: Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text(task.artisan.name)
                            .font(.headline)
                        if task.artisan.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.caption)
                                .foregroundStyle(.blue)
                        }
                    }
                    
                    ArtisanBadge(artisan: task.artisan, size: 14)
                    
                    Text("\(task.artisan.specialty) · \(task.artisan.region)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    StatusBadge(status: task.status)
                    
                    Label(task.category.name, systemImage: task.category.icon)
                        .font(.caption)
                        .foregroundStyle(Color.fromName(task.category.color))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.fromName(task.category.color).opacity(0.1), in: Capsule())
                }
                
                Text(task.title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.folkDark)
                
                Text(task.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal)
            
            // 认领状态显示
            if let claimStatus = store.claimStatus(for: task.id) {
                HStack(spacing: 8) {
                    Image(systemName: claimStatus == .pending ? "clock" : (claimStatus == .accepted ? "checkmark.circle" : "xmark.circle"))
                        .font(.caption)
                    Text("认领状态: \(claimStatus.rawValue)")
                        .font(.caption)
                }
                .foregroundStyle(claimStatus == .accepted ? .green : (claimStatus == .pending ? .orange : .red))
                .padding(.horizontal)
            }
            
            HStack(spacing: 24) {
                InfoPill(icon: "doc.text", text: "\(task.submissionCount)份方案")
                InfoPill(icon: "eye", text: "\(task.viewCount)次浏览")
                if task.status == .open {
                    InfoPill(icon: "clock", text: "剩余\(task.daysRemaining)天", color: task.daysRemaining <= 5 ? .red : .secondary)
                }
                InfoPill(icon: "calendar", text: "截止 \(task.deadlineText)")
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - 任务详情
    private var detailContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 12) {
                Label("设计需求", systemImage: "list.bullet.rectangle")
                    .font(.headline)
                    .foregroundStyle(Color.folkDark)
                
                Text(task.requirements)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .lineSpacing(4)
            }
            .padding()
            .background(.white, in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius))
            .padding(.horizontal)
            
            if let reward = task.rewardDescription {
                VStack(alignment: .leading, spacing: 8) {
                    Label("奖励说明", systemImage: "gift.fill")
                        .font(.headline)
                        .foregroundStyle(Color.folkDark)
                    
                    Text(reward)
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                }
                .padding()
                .background(
                    LinearGradient(colors: [Color.folkSecondary.opacity(0.08), .folkSecondary.opacity(0.03)], startPoint: .leading, endPoint: .trailing),
                    in: RoundedRectangle(cornerRadius: FolkTheme.cornerRadius)
                )
                .padding(.horizontal)
            }
            
            if !task.referenceImages.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Label("参考图片", systemImage: "photo.on.rectangle")
                        .font(.headline)
                        .foregroundStyle(Color.folkDark)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(task.referenceImages, id: \.self) { image in
                                Image(systemName: image)
                                    .font(.system(size: 32))
                                    .foregroundStyle(Color.fromName(task.category.color).opacity(0.5))
                                    .frame(width: 120, height: 120)
                                    .background(Color.fromName(task.category.color).opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    // MARK: - 已提交方案
    private var submissionsContent: some View {
        VStack(spacing: 12) {
            if task.submissionCount == 0 {
                VStack(spacing: 12) {
                    Image(systemName: "tray")
                        .font(.system(size: 40))
                        .foregroundStyle(.tertiary)
                    Text("暂无提交方案")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("成为第一个提交方案的设计师吧！")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                .padding(.top, 40)
            } else {
                ForEach(0..<task.submissionCount, id: \.self) { index in
                    SubmissionPreview(index: index, task: task, isArtisanView: store.currentUser?.id == task.artisan.id) {
                        selectedSubmissionIndex = index
                        showRejectionFeedback = true
                    } approveAction: {
                        print("方案\(index + 1)已通过")
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
    
    // MARK: - 底部操作栏
    private var bottomBar: some View {
        HStack(spacing: 12) {
            if task.status == .open {
                // 认领按钮
                if !store.hasClaimed(taskID: task.id) {
                    Button {
                        Task {
                            isClaiming = true
                            do {
                                try await store.claimTask(taskID: task.id)
                                showClaimSuccess = true
                            } catch {
                                print("认领失败: \(error.localizedDescription)")
                            }
                            isClaiming = false
                        }
                    } label: {
                        HStack(spacing: 4) {
                            if isClaiming {
                                ProgressView()
                                    .scaleEffect(0.8)
                            } else {
                                Image(systemName: "hand.tap.fill")
                            }
                            Text(isClaiming ? "认领中..." : "认领任务")
                        }
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.folkAccent, in: RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(.white)
                    }
                }
                
                // 提交方案按钮
                Button {
                    showSubmitSheet = true
                } label: {
                    Label("提交方案", systemImage: "paperplane.fill")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.folkPrimary, in: RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(.white)
                }
            } else {
                Text("任务\(task.status.rawValue)")
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(.ultraThinMaterial)
    }
    
    // MARK: - 认领成功弹窗
    private var claimSuccessSheet: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.green)
            
            Text("认领成功！")
                .font(.title)
                .fontWeight(.bold)
            
            Text("传承人将在24小时内审核你的认领申请")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            
            Button {
                showClaimSuccess = false
            } label: {
                Text("我知道了")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.folkPrimary, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
            }
        }
        .padding()
        .background(Color.folkBackground)
        .cornerRadius(16)
        .frame(maxWidth: 300)
    }
    
    // MARK: - 退回反馈弹窗
    private var rejectionFeedbackSheet: some View {
        VStack(spacing: 16) {
            Text("退回修改")
                .font(.title)
                .fontWeight(.bold)
            
            Text("请填写修改建议，设计师会根据你的反馈进行修改")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            TextField("请输入修改建议...", text: $rejectionReason, axis: .vertical)
                .lineLimit(3...6)
                .padding()
                .background(.white, in: RoundedRectangle(cornerRadius: 12))
            
            HStack(spacing: 12) {
                Button {
                    showRejectionFeedback = false
                } label: {
                    Text("取消")
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(.gray.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
                }
                
                Button {
                    print("退回方案\(selectedSubmissionIndex ?? 0)，建议: \(rejectionReason)")
                    showRejectionFeedback = false
                } label: {
                    Text("确认退回")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.red, in: RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(.white)
                }
                .disabled(rejectionReason.isEmpty)
            }
        }
        .padding()
        .background(Color.folkBackground)
        .cornerRadius(16)
        .frame(maxWidth: 320)
    }
}

/// 信息标签
struct InfoPill: View {
    let icon: String
    let text: String
    var color: Color = .secondary
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.caption2)
            Text(text)
                .font(.caption)
        }
        .foregroundStyle(color)
    }
}

/// 方案预览卡片（增强版：支持评审按钮）
struct SubmissionPreview: View {
    let index: Int
    let task: CoCreationTask
    let isArtisanView: Bool
    let rejectAction: () -> Void
    let approveAction: () -> Void
    
    private let designerNames = ["林小溪", "周设计", "陈创意", "赵巧手", "王匠心"]
    private let designTitles = ["传统与现代的对话", "古韵新生", "纹样重构", "跨界融合", "极简非遗"]
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: "photo.art.frame")
                    .font(.title2)
                    .foregroundStyle(Color.fromName(task.category.color).opacity(0.5))
                    .frame(width: 72, height: 72)
                    .background(Color.fromName(task.category.color).opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(designTitles[index % designTitles.count])
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "person.circle")
                            .font(.caption2)
                        Text(designerNames[index % designerNames.count])
                            .font(.caption)
                    }
                    .foregroundStyle(.secondary)
                    
                    Text("方案\(index + 1)")
                        .font(.caption2)
                        .foregroundStyle(Color.folkAccent)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            
            // 评审操作按钮（仅传承人可见）
            if isArtisanView {
                HStack(spacing: 12) {
                    Button {
                        rejectAction()
                    } label: {
                        Text("退回修改")
                            .font(.caption)
                            .fontWeight(.medium)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(Color.red.opacity(0.1), in: Capsule())
                            .foregroundStyle(.red)
                    }
                    
                    Button {
                        approveAction()
                    } label: {
                        Text("通过")
                            .font(.caption)
                            .fontWeight(.medium)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(Color.green.opacity(0.1), in: Capsule())
                            .foregroundStyle(.green)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: 10))
        .shadow(color: .black.opacity(0.03), radius: 4, y: 1)
    }
}

/// 提交方案表单（增强版）
struct SubmitWorkSheet: View {
    let task: CoCreationTask
    @Environment(AppStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var description = ""
    @State private var isSubmitting = false
    @State private var showSuccess = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("方案信息") {
                    TextField("方案标题", text: $title)
                    
                    TextField("方案描述", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                    
                    Label(task.category.name, systemImage: task.category.icon)
                        .font(.caption)
                        .foregroundStyle(Color.fromName(task.category.color))
                }
                
                Section("上传图片") {
                    Button {
                        // 选择图片
                    } label: {
                        Label("选择设计稿", systemImage: "photo.badge.plus")
                    }
                    
                    Button {
                        // AI提取
                    } label: {
                        Label("AI提取纹样素材", systemImage: "wand.and.stars")
                            .foregroundStyle(Color.folkAccent)
                    }
                }
                
                Section {
                    Button {
                        Task {
                            isSubmitting = true
                            do {
                                try await store.submitWorkEnhanced(taskID: task.id, title: title, description: description)
                                showSuccess = true
                            } catch {
                                print("提交失败: \(error.localizedDescription)")
                            }
                            isSubmitting = false
                        }
                    } label: {
                        HStack(spacing: 8) {
                            if isSubmitting {
                                ProgressView()
                                    .scaleEffect(0.8)
                            }
                            Text(isSubmitting ? "提交中..." : "提交方案")
                        }
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                    }
                    .disabled(title.isEmpty || description.isEmpty || isSubmitting)
                }
            }
            .navigationTitle("提交方案")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
            }
            .sheet(isPresented: $showSuccess) {
                successSheet
            }
        }
    }
    
    private var successSheet: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.green)
            
            Text("提交成功！")
                .font(.title)
                .fontWeight(.bold)
            
            Text("传承人将尽快评审你的方案")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Button {
                showSuccess = false
                dismiss()
            } label: {
                Text("我知道了")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.folkPrimary, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
            }
        }
        .padding()
        .background(Color.folkBackground)
        .cornerRadius(16)
        .frame(maxWidth: 300)
    }
}

#Preview {
    NavigationStack {
        TaskDetailView(task: MockData.tasks[0])
    }
    .environment(AppStore())
}