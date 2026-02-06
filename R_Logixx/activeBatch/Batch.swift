import Foundation

struct Batch {

    let id: String
    let name: String
    let timing: String
    let studentCount: Int
    let isActive: Bool

    init(id: String, data: [String: Any]) {
        self.id = id
        self.name = data["name"] as? String ?? ""
        self.timing = data["timing"] as? String ?? ""
        self.studentCount = data["studentCount"] as? Int ?? 0
        self.isActive = data["isActive"] as? Bool ?? true
    }
}

