import SwiftUI

struct CommunitiesTab: View {
    @State private var searchText = ""
    
    // Dummy data
    let communities = [
        Community(id: "1", name: "Atlanta Skaters", description: "The main ATL skating community", memberCount: 234, isPrivate: false, imageURL: nil),
        Community(id: "2", name: "Midtown Cruisers", description: "Cruising through Midtown streets", memberCount: 89, isPrivate: false, imageURL: nil),
        Community(id: "3", name: "GA Downhill Crew", description: "For the hill bombers 🔥", memberCount: 45, isPrivate: true, imageURL: nil),
        Community(id: "4", name: "Decatur Skate Fam", description: "East side represent", memberCount: 67, isPrivate: false, imageURL: nil),
    ]
    
    var filteredCommunities: [Community] {
        if searchText.isEmpty {
            return communities
        }
        return communities.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredCommunities) { community in
                NavigationLink(destination: CommunityDetailView(community: community)) {
                    CommunityRow(community: community)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Communities")
            .searchable(text: $searchText, prompt: "Search communities")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Create community action
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
        }
    }
}

struct CommunityRow: View {
    let community: Community
    
    var body: some View {
        HStack(spacing: 12) {
            // Placeholder avatar
            Circle()
                .fill(Color.orange.gradient)
                .frame(width: 50, height: 50)
                .overlay {
                    Text(String(community.name.prefix(1)))
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(community.name)
                        .font(.headline)
                    if community.isPrivate {
                        Image(systemName: "lock.fill")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                Text(community.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                Text("\(community.memberCount) members")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}

struct CommunityDetailView: View {
    let community: Community
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Header
                VStack(spacing: 8) {
                    Circle()
                        .fill(Color.orange.gradient)
                        .frame(width: 80, height: 80)
                        .overlay {
                            Text(String(community.name.prefix(1)))
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                        }
                    
                    Text(community.name)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(community.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    Text("\(community.memberCount) members")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                    
                    Button {
                        // Join action
                    } label: {
                        Text(community.isPrivate ? "Request to Join" : "Join Community")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.horizontal)
                }
                .padding()
                
                Divider()
                
                // Posts placeholder
                VStack(alignment: .leading, spacing: 12) {
                    Text("Posts")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    Text("No posts yet. Be the first to post!")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 40)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    // Create post
                } label: {
                    Image(systemName: "square.and.pencil")
                }
            }
        }
    }
}

#Preview {
    CommunitiesTab()
}
