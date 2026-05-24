//
//  TNBookResponseBody.swift
//  LaraSwiftUI
//
//  Created by TechnoNext on 2026/05/23.
//

import Foundation

struct TNBookResponseBody: Decodable, Identifiable {
    let id: Int?
    let title, author, createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, title, author
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
