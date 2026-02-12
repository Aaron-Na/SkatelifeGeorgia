import Foundation
import CoreLocation

struct Place: Identifiable, Codable {
    let id: String
    var name: String
    var description: String
    var type: PlaceType
    var latitude: Double
    var longitude: Double
    var photos: [String] // URLs
    var visibility: PlaceVisibility
    var status: PlaceStatus
    var createdBy: String // userId
    var createdAt: Date
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

enum PlaceType: String, Codable, CaseIterable {
    case park
    case hill
    case shop
    case spot
    
    var displayName: String {
        switch self {
        case .park: return "Skatepark"
        case .hill: return "Hill"
        case .shop: return "Shop"
        case .spot: return "Spot"
        }
    }
    
    var iconName: String {
        switch self {
        case .park: return "figure.skating"
        case .hill: return "arrow.down.right"
        case .shop: return "storefront.fill"
        case .spot: return "mappin"
        }
    }
}

enum PlaceVisibility: String, Codable {
    case `private`
    case `public`
}

enum PlaceStatus: String, Codable {
    case approved
    case pending
    case rejected
    
    var displayName: String {
        switch self {
        case .approved: return "Approved"
        case .pending: return "Pending Review"
        case .rejected: return "Rejected"
        }
    }
}
