import Foundation

struct Listing: Identifiable, Codable {
    let id: String
    var title: String
    var price: Int
    var condition: ListingCondition
    var category: ListingCategory
    var description: String
    var photos: [String] // URLs
    var sellerId: String
    var sellerName: String
    var location: String // City/area
    var status: ListingStatus
    var createdAt: Date
    
    init(id: String, title: String, price: Int, condition: ListingCondition, category: ListingCategory, description: String, photos: [String] = [], sellerId: String = "", sellerName: String, location: String, status: ListingStatus = .active, createdAt: Date = Date()) {
        self.id = id
        self.title = title
        self.price = price
        self.condition = condition
        self.category = category
        self.description = description
        self.photos = photos
        self.sellerId = sellerId
        self.sellerName = sellerName
        self.location = location
        self.status = status
        self.createdAt = createdAt
    }
}

enum ListingCondition: String, Codable, CaseIterable {
    case new
    case used
    
    var displayName: String {
        switch self {
        case .new: return "New"
        case .used: return "Used"
        }
    }
}

enum ListingCategory: String, Codable, CaseIterable {
    case decks
    case trucks
    case wheels
    case bearings
    case hardware
    case apparel
    case other
    
    var displayName: String {
        switch self {
        case .decks: return "Decks"
        case .trucks: return "Trucks"
        case .wheels: return "Wheels"
        case .bearings: return "Bearings"
        case .hardware: return "Hardware"
        case .apparel: return "Apparel"
        case .other: return "Other"
        }
    }
}

enum ListingStatus: String, Codable {
    case active
    case sold
    case removed
}
