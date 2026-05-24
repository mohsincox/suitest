import Foundation

struct TNAPIEndPoint {
    static let baseURL = "http://localhost:8000/api"

    enum Auth {
        static var login:    URL? { URL(string: "\(TNAPIEndPoint.baseURL)/login") }
        static var register: URL? { URL(string: "\(TNAPIEndPoint.baseURL)/register") }
        static var logout:   URL? { URL(string: "\(TNAPIEndPoint.baseURL)/logout") }
        static var me:       URL? { URL(string: "\(TNAPIEndPoint.baseURL)/me") }
    }

    enum Posts {
        static var list: URL? { URL(string: "\(TNAPIEndPoint.baseURL)/posts") }
        static func detail(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/posts/\(id)") }
        static func update(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/posts/\(id)") }
        static func delete(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/posts/\(id)") }
    }

    enum Todos {
        static var list:    URL? { URL(string: "\(TNAPIEndPoint.baseURL)/todos") }
        static var reorder: URL? { URL(string: "\(TNAPIEndPoint.baseURL)/todos/reorder") }
        static func update(id: String) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/todos/\(id)") }
        static func delete(id: String) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/todos/\(id)") }
    }
    
    enum Contents {
        static var list: URL? { URL(string: "\(TNAPIEndPoint.baseURL)/contents") }
        static func detail(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/contents/\(id)") }
        static func update(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/contents/\(id)") }
        static func delete(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/contents/\(id)") }
    }
    
    enum Books {
        static var list: URL? { URL(string: "\(TNAPIEndPoint.baseURL)/books") }
        static func detail(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/books/\(id)") }
        static func update(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/books/\(id)") }
        static func delete(id: Int) -> URL? { URL(string: "\(TNAPIEndPoint.baseURL)/books/\(id)") }
    }
}
