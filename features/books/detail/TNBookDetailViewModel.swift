//
//  TNBookDetailViewModel.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import Foundation

final class TNBookDetailViewModel: ObservableObject {
    @Published var book: TNBookResponseBody
    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var isDeleted = false

    private let apiService: TNBookApiService

    init(book: TNBookResponseBody, apiService: TNBookApiService = TNBookApiService()) {
        self.book = book
        self.apiService = apiService
    }

    func deleteBook() async {
        guard let id = book.id else { return }
        await MainActor.run { isLoading = true }
        let result = await apiService.deleteBook(id: id)
        await MainActor.run {
            isLoading = false
            switch result {
            case .success:             isDeleted = true
            case .failure(let error):  errorMessage = error.errorMessage
            }
        }
    }
}
