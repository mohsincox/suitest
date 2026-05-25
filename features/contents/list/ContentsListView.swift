//
//  ContentsListView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import SwiftUI

struct ContentsListView: View {
    @StateObject private var viewModel = ContentsListViewModel()
    @State private var showCreateForm = false
    @EnvironmentObject private var appState: AppState

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "My Contents",
                     leadingButtonAction: { appState.mainDestination = .tabBar },
                     trailingButtonTitle: "Add",
                     trailingButtonAction: { showCreateForm = true })
            content
        }
        .background(Color(.systemBackground))
        .onAppear { Task { await viewModel.loadContents() } }
        .sheet(isPresented: $showCreateForm,
               onDismiss: { Task { await viewModel.loadContents() } }) {
            ContentFormView(mode: .create)
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.contents.isEmpty {
            Spacer(); ProgressView(); Spacer()
        } else if viewModel.contents.isEmpty {
            emptyState
        } else {
            contentsList
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "doc.text").font(.system(size: 48)).foregroundColor(.secondary)
            Text("No Contents yet").font(.title3).foregroundColor(.secondary)
            Text("Tap Add to create your first content").font(.subheadline).foregroundColor(.secondary)
            Spacer()
        }
    }

    private var contentsList: some View {
        List {
            ForEach(viewModel.contents) { content in
                NavigationLink {
                    ContentDetailView(content: content)
                } label: {
                    ContentRowView(content: content)
                }
            }
            .onDelete { indexSet in
                indexSet.forEach { i in
                    if let id = viewModel.contents[i].id {
                        Task { await viewModel.deleteContent(id: id) }
                    }
                }
            }
        }
        .listStyle(.plain)
        .refreshable { await viewModel.loadContents() }
    }
}

struct ContentRowView: View {
    let content: TNContentResponseBody

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(content.title ?? "")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.primary).lineLimit(1)
            Text(content.description ?? "")
                .font(.subheadline)
                .foregroundColor(.secondary).lineLimit(2)
        }
        .padding(.vertical, 4)
    }
}
