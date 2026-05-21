import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            PostsNavigationView()
                .tabItem { Label("Posts", systemImage: "doc.text") }

            TodosNavigationView()
                .tabItem { Label("Todos", systemImage: "checklist") }

            ProfileNavigationView()
                .tabItem { Label("Profile", systemImage: "person.circle") }
        }
    }
}
