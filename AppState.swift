import Foundation

enum MainDestination {
    case tabBar
    case contents
    case books
}

final class AppState: ObservableObject {
    @Published var isAuthenticated: Bool
    @Published var isDrawerOpen: Bool = false
    @Published var selectedTab: Int = 0
    @Published var mainDestination: MainDestination = .tabBar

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
