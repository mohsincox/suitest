import SwiftUI

struct ProfileNavigationView: View {
    var body: some View {
        NavigationStack {
            ProfileView()
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
