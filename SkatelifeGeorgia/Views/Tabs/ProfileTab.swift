import SwiftUI

struct ProfileTab: View {
    var body: some View {
        NavigationStack {
            List {
                // Profile header
                Section {
                    HStack(spacing: 16) {
                        Circle()
                            .fill(Color.orange.gradient)
                            .frame(width: 70, height: 70)
                            .overlay {
                                Image(systemName: "person.fill")
                                    .font(.title)
                                    .foregroundStyle(.white)
                            }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Skater")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Sign in to save your spots")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                // My stuff
                Section("My Stuff") {
                    NavigationLink(destination: MySpotsView()) {
                        Label("My Spots", systemImage: "mappin.circle.fill")
                    }
                    NavigationLink(destination: MySubmissionsView()) {
                        Label("My Submissions", systemImage: "paperplane.fill")
                    }
                    NavigationLink(destination: MyListingsView()) {
                        Label("My Listings", systemImage: "tag.fill")
                    }
                    NavigationLink(destination: MyCommunitiesView()) {
                        Label("My Communities", systemImage: "person.3.fill")
                    }
                }
                
                // Settings
                Section("Settings") {
                    NavigationLink(destination: SettingsView()) {
                        Label("Settings", systemImage: "gearshape.fill")
                    }
                    NavigationLink(destination: PrivacyView()) {
                        Label("Privacy", systemImage: "hand.raised.fill")
                    }
                    NavigationLink(destination: HelpView()) {
                        Label("Help & Support", systemImage: "questionmark.circle.fill")
                    }
                }
                
                // Admin section (will be conditional later)
                Section("Admin") {
                    NavigationLink(destination: AdminReviewView()) {
                        Label("Review Submissions", systemImage: "checkmark.shield.fill")
                    }
                }
                
                // Sign in button
                Section {
                    Button {
                        // Sign in action
                    } label: {
                        HStack {
                            Spacer()
                            Text("Sign In")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}

// MARK: - Placeholder Views

struct MySpotsView: View {
    var body: some View {
        ContentUnavailableView(
            "No Spots Yet",
            systemImage: "mappin.slash",
            description: Text("Your saved spots will appear here")
        )
        .navigationTitle("My Spots")
    }
}

struct MySubmissionsView: View {
    var body: some View {
        ContentUnavailableView(
            "No Submissions",
            systemImage: "paperplane",
            description: Text("Spots you've submitted for approval will appear here")
        )
        .navigationTitle("My Submissions")
    }
}

struct MyListingsView: View {
    var body: some View {
        ContentUnavailableView(
            "No Listings",
            systemImage: "tag",
            description: Text("Your marketplace listings will appear here")
        )
        .navigationTitle("My Listings")
    }
}

struct MyCommunitiesView: View {
    var body: some View {
        ContentUnavailableView(
            "No Communities",
            systemImage: "person.3",
            description: Text("Communities you've joined will appear here")
        )
        .navigationTitle("My Communities")
    }
}

struct SettingsView: View {
    var body: some View {
        List {
            Section("Account") {
                Text("Email")
                Text("Change Password")
            }
            Section("Notifications") {
                Toggle("Push Notifications", isOn: .constant(true))
                Toggle("Email Notifications", isOn: .constant(false))
            }
        }
        .navigationTitle("Settings")
    }
}

struct PrivacyView: View {
    var body: some View {
        List {
            Section("Blocked Users") {
                Text("No blocked users")
                    .foregroundStyle(.secondary)
            }
            Section("Data") {
                Button("Delete Account", role: .destructive) {
                    // Delete action
                }
            }
        }
        .navigationTitle("Privacy")
    }
}

struct HelpView: View {
    var body: some View {
        List {
            Section {
                Link("Contact Support", destination: URL(string: "mailto:support@skatelifegeorgia.com")!)
                Link("Report a Bug", destination: URL(string: "mailto:bugs@skatelifegeorgia.com")!)
            }
            Section("About") {
                HStack {
                    Text("Version")
                    Spacer()
                    Text("1.0.0")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Help & Support")
    }
}

struct AdminReviewView: View {
    var body: some View {
        ContentUnavailableView(
            "No Pending Submissions",
            systemImage: "checkmark.circle",
            description: Text("All submissions have been reviewed")
        )
        .navigationTitle("Review Submissions")
    }
}

#Preview {
    ProfileTab()
}
