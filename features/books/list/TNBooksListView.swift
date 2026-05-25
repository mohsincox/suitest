//
//  BooksListView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import SwiftUI

struct TNBooksListView: View {
    @StateObject private var viewModel = TNBooksListViewModel()
    @State private var showCreateForm = false
    @EnvironmentObject private var appState: AppState

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "Books List",
                     leadingButtonAction: { appState.mainDestination = .tabBar },
                     trailingButtonTitle: "Add",
                     trailingButtonAction: { showCreateForm = true })
            content
        }
        .background(Color(.systemBackground))
        .onAppear { Task { await viewModel.loadBooks() } }
        .sheet(isPresented: $showCreateForm,
               onDismiss: { Task { await viewModel.loadBooks() } }) {
//            TNCreateBookView(
//                viewModel: TNCreateBookViewModel(apiService: TNBookApiService())
//            )
            
            TNCreateBookView()
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.books.isEmpty {
            Spacer(); ProgressView(); Spacer()
        } else if viewModel.books.isEmpty {
            emptyState
        } else {
            booksList
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "doc.text").font(.system(size: 48)).foregroundColor(.secondary)
            Text("No books yet").font(.title3).foregroundColor(.secondary)
            Text("Tap Add to create your first book").font(.subheadline).foregroundColor(.secondary)
            Spacer()
        }
    }

    private var booksList: some View {
        List {
            ForEach(viewModel.books) { book in
                NavigationLink {
                    TNBookDetailView(book: book)
                } label: {
                    BookRowView(book: book)
                }
            }
            .onDelete { indexSet in
                indexSet.forEach { i in
                    if let id = viewModel.books[i].id {
                        Task { await viewModel.deleteBook(id: id) }
                    }
                }
            }
        }
        .listStyle(.plain)
        .refreshable { await viewModel.loadBooks() }
    }
}

struct BookRowView: View {
    let book: TNBookResponseBody

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(book.title ?? "")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.primary).lineLimit(1)
            Text(book.author ?? "")
                .font(.subheadline)
                .foregroundColor(.secondary).lineLimit(2)
        }
        .padding(.vertical, 4)
    }
}
