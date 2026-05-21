import SwiftUI

struct TodosNavigationView: View {
    var body: some View {
        NavigationStack {
            TodosListView()
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
