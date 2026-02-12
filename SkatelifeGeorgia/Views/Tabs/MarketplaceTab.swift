import SwiftUI

struct MarketplaceTab: View {
    @State private var searchText = ""
    @State private var selectedCategory: ListingCategory? = nil
    
    // Dummy data
    let listings = [
        Listing(id: "1", title: "Element Deck 8.0", price: 45, condition: .used, category: .decks, description: "Good condition, minor scratches", sellerName: "Jake", location: "Atlanta"),
        Listing(id: "2", title: "Spitfire Wheels 54mm", price: 30, condition: .new, category: .wheels, description: "Brand new, never mounted", sellerName: "Mike", location: "Decatur"),
        Listing(id: "3", title: "Independent Trucks 149", price: 55, condition: .used, category: .trucks, description: "Well broken in, smooth turning", sellerName: "Sarah", location: "Midtown"),
        Listing(id: "4", title: "Bones Reds Bearings", price: 15, condition: .new, category: .bearings, description: "Sealed in package", sellerName: "Chris", location: "Buckhead"),
    ]
    
    var filteredListings: [Listing] {
        var result = listings
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        if !searchText.isEmpty {
            result = result.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
        }
        return result
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        CategoryChip(title: "All", isSelected: selectedCategory == nil) {
                            selectedCategory = nil
                        }
                        ForEach(ListingCategory.allCases, id: \.self) { category in
                            CategoryChip(title: category.displayName, isSelected: selectedCategory == category) {
                                selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                .background(Color(.systemBackground))
                
                // Listings grid
                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(filteredListings) { listing in
                            NavigationLink(destination: ListingDetailView(listing: listing)) {
                                ListingCard(listing: listing)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Marketplace")
            .searchable(text: $searchText, prompt: "Search listings")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Create listing action
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
        }
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.orange : Color.gray.opacity(0.2))
                .foregroundStyle(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
    }
}

struct ListingCard: View {
    let listing: Listing
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Placeholder image
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.gray.opacity(0.2))
                .aspectRatio(1, contentMode: .fit)
                .overlay {
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(.gray)
                }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(listing.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(1)
                
                Text("$\(listing.price)")
                    .font(.headline)
                    .foregroundStyle(.orange)
                
                HStack {
                    Text(listing.condition.displayName)
                        .font(.caption)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(listing.condition == .new ? Color.green.opacity(0.2) : Color.gray.opacity(0.2))
                        .foregroundStyle(listing.condition == .new ? .green : .secondary)
                        .clipShape(Capsule())
                    
                    Spacer()
                    
                    Text(listing.location)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

struct ListingDetailView: View {
    let listing: Listing
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Image placeholder
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.gray.opacity(0.2))
                    .aspectRatio(1, contentMode: .fit)
                    .overlay {
                        Image(systemName: "photo")
                            .font(.system(size: 60))
                            .foregroundStyle(.gray)
                    }
                
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("$\(listing.price)")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.orange)
                        
                        Spacer()
                        
                        Text(listing.condition.displayName)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(listing.condition == .new ? Color.green.opacity(0.2) : Color.gray.opacity(0.2))
                            .foregroundStyle(listing.condition == .new ? .green : .secondary)
                            .clipShape(Capsule())
                    }
                    
                    Text(listing.title)
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text(listing.description)
                        .foregroundStyle(.secondary)
                    
                    Divider()
                    
                    // Seller info
                    HStack {
                        Circle()
                            .fill(Color.orange.gradient)
                            .frame(width: 40, height: 40)
                            .overlay {
                                Text(String(listing.sellerName.prefix(1)))
                                    .fontWeight(.bold)
                                    .foregroundStyle(.white)
                            }
                        
                        VStack(alignment: .leading) {
                            Text(listing.sellerName)
                                .fontWeight(.medium)
                            Text(listing.location)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                    }
                }
                .padding(.horizontal)
                
                Spacer(minLength: 80)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            Button {
                // Message seller action
            } label: {
                Text("Message Seller")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
            .background(.ultraThinMaterial)
        }
    }
}

#Preview {
    MarketplaceTab()
}
