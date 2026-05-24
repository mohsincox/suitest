//
//  TNCreateBookView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import SwiftUI

struct TNCreateBookView: View {
    @StateObject private var viewModel: TNCreateBookViewModel
    @Environment(\.dismiss) private var dismiss
    
//    init(viewModel: TNCreateBookViewModel = TNCreateBookViewModel(apiService: TNBookApiService())) {
//            _viewModel = StateObject(wrappedValue: viewModel)
//        }
    
    init() {
        _viewModel = StateObject(wrappedValue: TNCreateBookViewModel(apiService: TNBookApiService()))
    }

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "Create Book", leadingButtonAction: { dismiss() })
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
                    Task { await viewModel.createBook() }
                }
                .padding(.horizontal, -20)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
}
