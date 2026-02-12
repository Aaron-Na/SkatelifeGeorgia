import Foundation

struct Conversation: Identifiable, Codable {
    let id: String
    var participants: [String] // userIds
    var listingId: String?
    var lastMessage: String?
    var lastMessageAt: Date?
    var createdAt: Date
}

struct Message: Identifiable, Codable {
    let id: String
    var conversationId: String
    var senderId: String
    var text: String
    var timestamp: Date
    var isRead: Bool
}
