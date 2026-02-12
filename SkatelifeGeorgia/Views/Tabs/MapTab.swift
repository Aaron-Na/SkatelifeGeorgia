import SwiftUI
import MapKit

struct MapTab: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 33.7490, longitude: -84.3880), // Atlanta, GA
        span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
    )
    @State private var selectedFilter: PlaceType? = nil
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Map(coordinateRegion: $region)
                    .ignoresSafeArea(edges: .bottom)
                
                // Filter chips
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        FilterChip(title: "All", isSelected: selectedFilter == nil) {
                            selectedFilter = nil
                        }
                        FilterChip(title: "Parks", isSelected: selectedFilter == .park) {
                            selectedFilter = .park
                        }
                        FilterChip(title: "Hills", isSelected: selectedFilter == .hill) {
                            selectedFilter = .hill
                        }
                        FilterChip(title: "Shops", isSelected: selectedFilter == .shop) {
                            selectedFilter = .shop
                        }
                        FilterChip(title: "Spots", isSelected: selectedFilter == .spot) {
                            selectedFilter = .spot
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                .background(.ultraThinMaterial)
            }
            .navigationTitle("SkateLife Georgia")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Add pin action
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
        }
    }
}

struct FilterChip: View {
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

#Preview {
    MapTab()
}
