import SwiftUI

struct AuthFlowView: View {
    @EnvironmentObject private var appState: AppState
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            LoginView(
                onLoginSuccess: { appState.didLogin() },
                onRegisterTapped: { path.append("register") }
            )
            .navigationDestination(for: String.self) { _ in
                RegisterView(onRegisterSuccess: { appState.didLogin() })
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
