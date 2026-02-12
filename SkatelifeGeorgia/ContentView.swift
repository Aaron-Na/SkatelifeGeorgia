import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .map
    
    var body: some View {
        TabView(selection: $selectedTab) {
            MapTab()
                .tabItem {
                    Label("Map", systemImage: "map.fill")
                }
                .tag(Tab.map)
            
            CommunitiesTab()
                .tabItem {
                    Label("Communities", systemImage: "person.3.fill")
                }
                .tag(Tab.communities)
            
            MarketplaceTab()
                .tabItem {
                    Label("Marketplace", systemImage: "cart.fill")
                }
                .tag(Tab.marketplace)
            
            ProfileTab()
                .tabItem {
                    Label("Profile", systemImage: "person.circle.fill")
                }
                .tag(Tab.profile)
        }
        .tint(.orange)
    }
}

enum Tab: Hashable {
    case map
    case communities
    case marketplace
    case profile
}

#Preview {
    ContentView()
}
