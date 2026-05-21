import SwiftUI

struct PostsNavigationView: View {
    var body: some View {
        NavigationStack {
            PostsListView()
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
