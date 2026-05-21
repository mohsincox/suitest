import Foundation

final class PostDetailViewModel: ObservableObject {
    @Published var post: TNPostResponseBody
    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var isDeleted = false

    private let apiService: TNPostApiService

    init(post: TNPostResponseBody, apiService: TNPostApiService = TNPostApiService()) {
        self.post = post
        self.apiService = apiService
    }

    func deletePost() async {
        guard let id = post.id else { return }
        await MainActor.run { isLoading = true }
        let result = await apiService.deletePost(id: id)
        await MainActor.run {
            isLoading = false
            switch result {
            case .success:             isDeleted = true
            case .failure(let error):  errorMessage = error.errorMessage
            }
        }
    }
}
