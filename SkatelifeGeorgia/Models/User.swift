import Foundation

struct AppUser: Identifiable, Codable {
    let id: String
    var email: String
    var displayName: String
    var photoURL: String?
    var bio: String
    var skateStyles: [SkateStyle]
    var homeParkId: String?
    var favoriteShopId: String?
    var isAdmin: Bool
    var createdAt: Date
    var blockedUsers: [String]
    var badges: UserBadges
    var privacy: PrivacySettings
    
    // Stats (read-only, computed from other collections)
    var spotsApproved: Int
    var meetupsHosted: Int
    var listingsCompleted: Int
}

enum SkateStyle: String, Codable, CaseIterable {
    case street
    case park
    case vert
    case cruising
    case downhill
    case freestyle
    
    var displayName: String {
        switch self {
        case .street: return "Street"
        case .park: return "Park"
        case .vert: return "Vert"
        case .cruising: return "Cruising"
        case .downhill: return "Downhill"
        case .freestyle: return "Freestyle"
        }
    }
}

struct UserBadges: Codable {
    var founder: Bool
    // Future badges: verified, contributor, etc.
}

struct PrivacySettings: Codable {
    var profileVisibility: ProfileVisibility
    var messagingPermission: MessagingPermission
    var hideExactLocation: Bool
    var disableMarketplaceMessages: Bool
}

enum ProfileVisibility: String, Codable, CaseIterable {
    case `public`
    case usersOnly
    case `private`
    
    var displayName: String {
        switch self {
        case .public: return "Public"
        case .usersOnly: return "App Users Only"
        case .private: return "Private"
        }
    }
}

enum MessagingPermission: String, Codable, CaseIterable {
    case anyone
    case communityMembers
    case friendsOnly
    case nobody
    
    var displayName: String {
        switch self {
        case .anyone: return "Anyone"
        case .communityMembers: return "Community Members"
        case .friendsOnly: return "Friends Only"
        case .nobody: return "Nobody"
        }
    }
}

// MARK: - Default Values

extension PrivacySettings {
    static var `default`: PrivacySettings {
        PrivacySettings(
            profileVisibility: .public,
            messagingPermission: .anyone,
            hideExactLocation: false,
            disableMarketplaceMessages: false
        )
    }
}

extension UserBadges {
    static var empty: UserBadges {
        UserBadges(founder: false)
    }
}
