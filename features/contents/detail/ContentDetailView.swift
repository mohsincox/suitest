//
//  ContentDetailView.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import SwiftUI

struct ContentDetailView: View {
    @StateObject private var viewModel: ContentDetailViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false

    init(content: TNContentResponseBody) {
        _viewModel = StateObject(wrappedValue: ContentDetailViewModel(content: content))
    }

    var body: some View {
        VStack(spacing: .zero) {
            TNNavBar(title: "Content Detail",
                     leadingButtonAction: { dismiss() },
                     trailingButtonTitle: "Edit",
                     trailingButtonAction: { showEditSheet = true })
            content
        }
        .background(Color(.systemBackground))
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showEditSheet) {
            ContentFormView(mode: .edit(cont: viewModel.content))
        }
        .alert("Delete Content", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) { Task { await viewModel.deleteContent() } }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to delete this content?")
        }
        .onChange(of: viewModel.isDeleted) { _, isDeleted in
            if isDeleted { dismiss() }
        }
    }

    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(viewModel.content.title ?? "")
                    .font(.title2).fontWeight(.bold)
                Divider()
                Text(viewModel.content.description ?? "")
                    .font(.body).foregroundColor(.secondary)
                Spacer(minLength: 32)

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .font(.subheadline).foregroundColor(.red)
                }

                Button(action: { showDeleteAlert = true }) {
                    Text("Delete Content")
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
