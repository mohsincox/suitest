//
//  ContentsListViewModel.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import Foundation

final class ContentsListViewModel: ObservableObject {
    @Published var contents: [TNContentResponseBody] = []
    @Published var isLoading = false
    @Published var errorMessage = ""

    private let apiService: TNContentApiService

    init(apiService: TNContentApiService = TNContentApiService()) {
        self.apiService = apiService
    }

    func loadContents() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.getContents()
        await MainActor.run {
            isLoading = false
            switch result {
            case .success(let contents): self.contents = contents
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }

    func deleteContent(id: Int) async {
        let result = await apiService.deleteContent(id: id)
        await MainActor.run {
            switch result {
            case .success: contents.removeAll { $0.id == id }
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }
}
