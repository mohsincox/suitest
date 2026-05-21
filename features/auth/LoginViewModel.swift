import Foundation

final class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage = ""
    @Published var isLoading = false
    @Published var isLoggedIn = false

    var isValidInput: Bool {
        !email.isEmpty && email.contains("@") && !password.isEmpty
    }

    private let apiService: TNAuthApiService

    init(apiService: TNAuthApiService = TNAuthApiService()) {
        self.apiService = apiService
    }

    func login() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.login(requestBody: TNLoginRequestBody(email: email, password: password))
        await MainActor.run {
            isLoading = false
            switch result {
            case .success(let response):
                guard let token = response.token else {
                    errorMessage = "Login failed: no token received"
                    return
                }
                saveSession(token: token, user: response.user)
                isLoggedIn = true
            case .failure(let error):
                errorMessage = error.errorMessage
            }
        }
    }

    private func saveSession(token: String, user: TNUserResponseBody?) {
        KeychainStorageManager.shared.save(token, for: .accessToken)
        if let name  = user?.name  { KeychainStorageManager.shared.save(name,  for: .userName) }
        if let email = user?.email { KeychainStorageManager.shared.save(email, for: .userEmail) }
        if let id    = user?.id    { KeychainStorageManager.shared.save(String(id), for: .userId) }
    }
}
