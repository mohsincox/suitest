//
//  TNBookDetailView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import SwiftUI

struct TNBookDetailView: View {
    @StateObject private var viewModel: TNBookDetailViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false

    init(book: TNBookResponseBody) {
        _viewModel = StateObject(wrappedValue: TNBookDetailViewModel(book: book))
    }

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "Book Detail",
                     leadingButtonAction: { dismiss() },
                     trailingButtonTitle: "Edit",
                     trailingButtonAction: { showEditSheet = true }
            )
            content
        }
        .background(Color(.systemBackground))
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showEditSheet) {
            TNUpdateBookView(book: viewModel.book)
        }
        .alert("Delete Book", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) { Task { await viewModel.deleteBook() } }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to delete this book?")
        }
        .onChange(of: viewModel.isDeleted) { _, isDeleted in
            if isDeleted { dismiss() }
        }
    }

    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(viewModel.book.title ?? "")
                    .font(.title2).fontWeight(.bold)
                Divider()
                Text(viewModel.book.author ?? "")
                    .font(.body).foregroundColor(.secondary)
                Spacer(minLength: 32)

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .font(.subheadline).foregroundColor(.red)
                }

                Button(action: { showDeleteAlert = true }) {
                    Text("Delete Book")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity).frame(height: 52)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.red, lineWidth: 1))
                }
            }
            .padding(20)
        }
    }
}
