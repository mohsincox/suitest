//
//  TNCreateBookViewModel.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/24.
//

import Foundation

final class TNCreateBookViewModel: ObservableObject {
    @Published var title = ""
    @Published var author = ""
    @Published var isLoading = false
    @Published var errorMessage = ""
    @Published var isDone = false
    
    private let apiService: TNBookApiService
    
    init(title: String = "", author: String = "", isLoading: Bool = false, errorMessage: String = "", isDone: Bool = false, apiService: TNBookApiService) {
        self.title = title
        self.author = author
        self.isLoading = isLoading
        self.errorMessage = errorMessage
        self.isDone = isDone
        self.apiService = apiService
    }
    
    func createBook() async {
        await MainActor.run { isLoading = true; errorMessage = "" }
        let result = await apiService.createBook(requestBody: TNCreateBookRequestBody(title: title, author: author))
        await MainActor.run {
            isLoading = false
            switch result {
            case .success: isDone = true
            case .failure(let error): errorMessage = error.errorMessage
            }
        }
    }
}
