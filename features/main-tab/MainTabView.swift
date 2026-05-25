import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        TabView(selection: $appState.selectedTab) {
            PostsNavigationView()
                .tabItem { Label("Posts", systemImage: "doc.text") }
                .tag(0)

            TodosNavigationView()
                .tabItem { Label("Todos", systemImage: "checklist") }
                .tag(1)

            ProfileNavigationView()
                .tabItem { Label("Profile", systemImage: "person.circle") }
                .tag(2)
        }
    }
}
