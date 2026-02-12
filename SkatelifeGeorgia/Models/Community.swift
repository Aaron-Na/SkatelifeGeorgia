import Foundation

struct Community: Identifiable, Codable {
    let id: String
    var name: String
    var description: String
    var memberCount: Int
    var isPrivate: Bool
    var imageURL: String?
    var admins: [String] // userIds
    var createdAt: Date
    
    init(id: String, name: String, description: String, memberCount: Int, isPrivate: Bool, imageURL: String?, admins: [String] = [], createdAt: Date = Date()) {
        self.id = id
        self.name = name
        self.description = description
        self.memberCount = memberCount
        self.isPrivate = isPrivate
        self.imageURL = imageURL
        self.admins = admins
        self.createdAt = createdAt
    }
}

struct CommunityPost: Identifiable, Codable {
    let id: String
    var communityId: String
    var authorId: String
    var authorName: String
    var type: PostType
    var title: String
    var content: String
    var createdAt: Date
    
    // Meetup specific
    var meetupDate: Date?
    var meetupLocation: String?
    var meetupPlaceId: String? // Link to a Place
}

enum PostType: String, Codable {
    case normal
    case meetup
    case poll
}

struct Comment: Identifiable, Codable {
    let id: String
    var postId: String
    var authorId: String
    var authorName: String
    var content: String
    var createdAt: Date
}
