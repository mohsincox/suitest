//
//  ContentFormView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import SwiftUI

struct ContentFormView: View {
    @StateObject private var viewModel: ContentFormViewModel
    @Environment(\.dismiss) private var dismiss

    init(mode: ContentFormMode) {
        _viewModel = StateObject(wrappedValue: ContentFormViewModel(mode: mode))
    }

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: viewModel.screenTitle, leadingButtonAction: { dismiss() })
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
                TNTextField(title: "Title", placeholder: "Enter content title", text: $viewModel.title)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Description")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                    TextEditor(text: $viewModel.description)
                        .frame(minHeight: 160)
                        .padding(8)
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                }

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .font(.subheadline).foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                TNCommonButton(
                    title: viewModel.isLoading ? "Saving…" : "Save",
                    isEnabled: viewModel.isValidInput && !viewModel.isLoading
                ) {
                    Task { await viewModel.save() }
                }
                .padding(.horizontal, -20)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
}
