import Foundation

final class PostsListViewModel: ObservableObject {
    @Published var posts: [TNPostResponseBody] = []
    @Published var isLoading = false
    @Published var errorMessage = ""

    private let apiService: TNPostApiService

    init(apiService: TNPostApiService = TNPostApiService()) {
        self.apiService = apiService
    }

    func loadPosts() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.getPosts()
        await MainActor.run {
            isLoading = false
            switch result {
            case .success(let posts): self.posts = posts
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }

    func deletePost(id: Int) async {
        let result = await apiService.deletePost(id: id)
        await MainActor.run {
            switch result {
            case .success: posts.removeAll { $0.id == id }
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }
}
