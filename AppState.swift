import Foundation

final class AppState: ObservableObject {
    @Published var isAuthenticated: Bool

    init() {
        isAuthenticated = KeychainStorageManager.shared.get(.accessToken) != nil
    }

    func didLogin() {
        isAuthenticated = true
    }

    func didLogout() {
        KeychainStorageManager.shared.clearAll()
        isAuthenticated = false
    }
}
