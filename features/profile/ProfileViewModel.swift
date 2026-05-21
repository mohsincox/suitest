import Foundation

final class ProfileViewModel: ObservableObject {
    @Published var userName = ""
    @Published var userEmail = ""
    @Published var isLoading = false
    @Published var errorMessage = ""

    private let apiService: TNAuthApiService

    init(apiService: TNAuthApiService = TNAuthApiService()) {
        self.apiService = apiService
        loadCachedUser()
    }

    private func loadCachedUser() {
        userName  = KeychainStorageManager.shared.get(.userName)  ?? ""
        userEmail = KeychainStorageManager.shared.get(.userEmail) ?? ""
    }

    func fetchMe() async {
        let result = await apiService.getMe()
        await MainActor.run {
            switch result {
            case .success(let user):
                userName  = user.name  ?? userName
                userEmail = user.email ?? userEmail
            case .failure(let error):
                errorMessage = error.errorMessage
            }
        }
    }

    func logout() async {
        await MainActor.run { isLoading = true }
        _ = await apiService.logout()
        await MainActor.run { isLoading = false }
    }
}
