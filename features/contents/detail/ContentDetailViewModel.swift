//
//  ContentDetailViewModel.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import Foundation

final class ContentDetailViewModel: ObservableObject {
    @Published var content: TNContentResponseBody
    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var isDeleted = false

    private let apiService: TNContentApiService

    init(content: TNContentResponseBody, apiService: TNContentApiService = TNContentApiService()) {
        self.content = content
        self.apiService = apiService
    }

    func deleteContent() async {
        guard let id = content.id else { return }
        await MainActor.run { isLoading = true }
        let result = await apiService.deleteContent(id: id)
        await MainActor.run {
            isLoading = false
            switch result {
            case .success:             isDeleted = true
            case .failure(let error):  errorMessage = error.errorMessage
            }
        }
    }
}
