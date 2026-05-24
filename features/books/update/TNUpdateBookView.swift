//
//  TNUpdateBookView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import SwiftUI

struct TNUpdateBookView: View {
    @StateObject private var viewModel: TNUpdateBookViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(book: TNBookResponseBody) {
        _viewModel = StateObject(wrappedValue: TNUpdateBookViewModel(
            id:     book.id ?? 0,
            title:  book.title ?? "",
            author: book.author ?? "",
            apiService: TNBookApiService()
        ))
    }

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "Update Book", leadingButtonAction: { dismiss() })
            scrollableContent
        }
        .background(Color(.systemBackground))
        .onTapGesture { hideKeyboard() }
        .onChange(of: viewModel.isDone) { _, isDone in
            if isDone { dismiss() }
        }
    }

    private var scrollableContent: some View {
        ScrollView {
            VStack(spacing: 20) {
                TNTextField(title: "Title", placeholder: "Enter book title", text: $viewModel.title)
                TNTextField(title: "Author", placeholder: "Enter book author", text: $viewModel.author)

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .font(.subheadline).foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                TNCommonButton(
                    title: viewModel.isLoading ? "Saving…" : "Save",
//                    isEnabled: viewModel.isValidInput && !viewModel.isLoading
                ) {
                    Task { await viewModel.updateBook() }
                }
                .padding(.horizontal, -20)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
}
