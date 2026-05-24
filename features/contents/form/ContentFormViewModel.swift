//
//  ContentFormViewModel.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import Foundation

enum ContentFormMode {
    case create
    case edit(cont: TNContentResponseBody)
}

final class ContentFormViewModel: ObservableObject {
    @Published var title = ""
    @Published var description = ""
    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var isDone = false

    let mode: ContentFormMode
    private let apiService: TNContentApiService

    var screenTitle: String {
        if case .create = mode { return "New Content" }
        return "Edit Content"
    }

    var isValidInput: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        !description.trimmingCharacters(in: .whitespaces).isEmpty
    }

    init(mode: ContentFormMode, apiService: TNContentApiService = TNContentApiService()) {
        self.mode = mode
        self.apiService = apiService
        if case .edit(let content) = mode {
            title = content.title ?? ""
            description = content.description  ?? ""
        }
    }

    func save() async {
        switch mode {
        case .create:           await createContent()
        case .edit(let content):
            if let id = content.id { await updateContent(id: id) }
        }
    }

    private func createContent() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.createContent(requestBody: TNCreateContentRequestBody(title: title, description: description))
        await MainActor.run {
            isLoading = false
            switch result {
            case .success:            isDone = true
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }

    private func updateContent(id: Int) async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.updateContent(id: id, requestBody: TNUpdateContentRequestBody(title: title, description: description))
        await MainActor.run {
            isLoading = false
            switch result {
            case .success:            isDone = true
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }
}
