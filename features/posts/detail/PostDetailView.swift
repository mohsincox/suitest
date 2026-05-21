import SwiftUI

struct PostDetailView: View {
    @StateObject private var viewModel: PostDetailViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false

    init(post: TNPostResponseBody) {
        _viewModel = StateObject(wrappedValue: PostDetailViewModel(post: post))
    }

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "Post Detail",
                     leadingButtonAction: { dismiss() },
                     trailingButtonTitle: "Edit",
                     trailingButtonAction: { showEditSheet = true })
            content
        }
        .background(Color(.systemBackground))
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showEditSheet) {
            PostFormView(mode: .edit(post: viewModel.post))
        }
        .alert("Delete Post", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) { Task { await viewModel.deletePost() } }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to delete this post?")
        }
        .onChange(of: viewModel.isDeleted) { _, isDeleted in
            if isDeleted { dismiss() }
        }
    }

    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(viewModel.post.title ?? "")
                    .font(.title2).fontWeight(.bold)
                Divider()
                Text(viewModel.post.body ?? "")
                    .font(.body).foregroundColor(.secondary)
                Spacer(minLength: 32)

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .font(.subheadline).foregroundColor(.red)
                }

                Button(action: { showDeleteAlert = true }) {
                    Text("Delete Post")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity).frame(height: 52)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.red, lineWidth: 1))
                }
            }
            .padding(20)
        }
    }
}
