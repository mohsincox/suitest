//
//  ContentsNavigationView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import SwiftUI

struct ContentsNavigationView: View {
    var body: some View {
        NavigationStack {
            ContentsListView()
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}
