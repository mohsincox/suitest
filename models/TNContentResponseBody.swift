//
//  TNContentResponseBody.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import Foundation

struct TNContentResponseBody: Decodable, Identifiable {
    let id: Int?
    let userId: Int?
    let description: String?
    let title: String?
    let createdAt: String?
    let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, description, title
        case userId    = "user_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
