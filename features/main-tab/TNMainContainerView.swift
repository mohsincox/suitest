//
//  TNMainContainerView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/25.
//

import SwiftUI

struct TNMainContainerView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        ZStack(alignment: .leading) {
            // Layer 1 — main content (switches based on destination)
            mainContent
                .disabled(appState.isDrawerOpen)

            // Layer 2 — dark overlay
            if appState.isDrawerOpen {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture { closeDrawer() }
            }

            // Layer 3 — drawer panel
            TNDrawerMenuView { item in
                handleMenuTap(item)
            }
            .frame(width: TNConstants.drawerWidth)
            .transition(.identity)
            .offset(x: appState.isDrawerOpen ? 0 : -TNConstants.drawerWidth)
            .animation(.easeInOut(duration: 0.25), value: appState.isDrawerOpen)
        }
    }
    
    @ViewBuilder
    private var mainContent: some View {
        switch appState.mainDestination {
        case .tabBar:   MainTabView()
        case .contents: ContentsNavigationView()
        case .books:    TNBooksNavigationView()
        }
    }

    private func closeDrawer() {
        appState.isDrawerOpen = false
    }

    private func handleMenuTap(_ item: TNDrawerMenuItem) {
        closeDrawer()
        switch item {
        case .posts:
            appState.mainDestination = .tabBar
            appState.selectedTab = 0
        case .todos:
            appState.mainDestination = .tabBar
            appState.selectedTab = 1
        case .profile:
            appState.mainDestination = .tabBar
            appState.selectedTab = 2
        case .contents:
            appState.mainDestination = .contents
        case .books:
            appState.mainDestination = .books
        }
    }
}
