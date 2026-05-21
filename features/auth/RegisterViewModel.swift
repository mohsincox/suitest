import Foundation

final class RegisterViewModel: ObservableObject {
    @Published var name = ""
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage = ""
    @Published var isLoading = false
    @Published var isRegistered = false

    var isValidInput: Bool {
        !name.isEmpty && !email.isEmpty && email.contains("@") &&
        password.count >= TNConstants.Auth.minimumPasswordLength
    }

    private let apiService: TNAuthApiService

    init(apiService: TNAuthApiService = TNAuthApiService()) {
        self.apiService = apiService
    }

    func register() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let requestBody = TNRegisterRequestBody(name: name, email: email, password: password)
        let result = await apiService.register(requestBody: requestBody)
        await MainActor.run {
            isLoading = false
            switch result {
            case .success(let response):
                guard let token = response.token else {
                    errorMessage = "Registration failed: no token received"
                    return
                }
                KeychainStorageManager.shared.save(token, for: .accessToken)
                if let n  = response.user?.name  { KeychainStorageManager.shared.save(n,  for: .userName) }
                if let em = response.user?.email { KeychainStorageManager.shared.save(em, for: .userEmail) }
                if let id = response.user?.id    { KeychainStorageManager.shared.save(String(id), for: .userId) }
                isRegistered = true
            case .failure(let error):
                errorMessage = error.errorMessage
            }
        }
    }
}
