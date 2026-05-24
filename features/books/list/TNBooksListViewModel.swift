//
//  BooksListViewModel.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import Foundation

final class TNBooksListViewModel: ObservableObject {
    @Published var books: [TNBookResponseBody] = []
    @Published var isLoading = false
    @Published var errorMessage = ""

    private let apiService: TNBookApiService

    init(apiService: TNBookApiService = TNBookApiService()) {
        self.apiService = apiService
    }

    func loadBooks() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.getBooks()
        await MainActor.run {
            isLoading = false
            switch result {
            case .success(let books): self.books = books
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }

    func deleteBook(id: Int) async {
        let result = await apiService.deleteBook(id: id)
        await MainActor.run {
            switch result {
            case .success: books.removeAll { $0.id == id }
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }
}
