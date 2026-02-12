# SkatelifeGeorgia Development Guide

## Phase 1: Map MVP - Real Pin Annotations

### Goal
Display real pins on the map with filtering, tap-to-detail, and custom annotations.

---

## Step 1: Update to iOS 17 Map API

Your current `MapTab.swift` uses the older `Map(coordinateRegion:)` API. Migrate to the new iOS 17 `Map` with `Marker` or `Annotation`.

**Key changes:**
```swift
// OLD (iOS 14-16)
@State private var region = MKCoordinateRegion(...)
Map(coordinateRegion: $region)

// NEW (iOS 17+)
@State private var position: MapCameraPosition = .region(MKCoordinateRegion(...))
Map(position: $position) {
    ForEach(places) { place in
        Marker(place.name, coordinate: place.coordinate)
    }
}
```

**Why:** The new API supports `Marker`, `Annotation`, and `MapContentBuilder` for cleaner pin rendering.

---

## Step 2: Create a PlacesViewModel

Create `ViewModels/PlacesViewModel.swift`:

```swift
@Observable
class PlacesViewModel {
    var places: [Place] = []
    var selectedFilter: PlaceType? = nil
    var isLoading = false
    
    var filteredPlaces: [Place] {
        guard let filter = selectedFilter else { return places }
        return places.filter { $0.type == filter }
    }
    
    func loadPlaces() async {
        // For now: load dummy data
        // Later: fetch from Firestore
    }
}
```

**Inject into MapTab:**
```swift
@State private var viewModel = PlacesViewModel()
```

---

## Step 3: Add Dummy Places Data

Create sample places to test with:

```swift
static let samplePlaces: [Place] = [
    Place(id: "1", name: "Old Fourth Ward Skatepark", description: "ATL's best park", 
          type: .park, latitude: 33.7701, longitude: -84.3641, ...),
    Place(id: "2", name: "Ponce Hill", description: "Classic downhill run",
          type: .hill, latitude: 33.7734, longitude: -84.3656, ...),
    // Add 5-10 more across Georgia
]
```

---

## Step 4: Custom Map Annotations

For different pin colors/icons per `PlaceType`:

```swift
Map(position: $position) {
    ForEach(viewModel.filteredPlaces) { place in
        Annotation(place.name, coordinate: place.coordinate) {
            PlaceAnnotationView(place: place)
        }
    }
}
```

Create `PlaceAnnotationView.swift`:
```swift
struct PlaceAnnotationView: View {
    let place: Place
    
    var body: some View {
        VStack(spacing: 0) {
            Image(systemName: place.type.iconName)
                .font(.title2)
                .foregroundStyle(.white)
                .padding(8)
                .background(colorForType(place.type))
                .clipShape(Circle())
            
            // Triangle pointer
            Image(systemName: "triangle.fill")
                .font(.caption)
                .foregroundStyle(colorForType(place.type))
                .rotationEffect(.degrees(180))
                .offset(y: -3)
        }
    }
    
    func colorForType(_ type: PlaceType) -> Color {
        switch type {
        case .park: return .orange
        case .hill: return .red
        case .shop: return .blue
        case .spot: return .green
        }
    }
}
```

---

## Step 5: Tap Pin → Detail Sheet

Use `@State var selectedPlace: Place?` and `.sheet`:

```swift
@State private var selectedPlace: Place?

Map(position: $position, selection: $selectedPlace) {
    ForEach(viewModel.filteredPlaces) { place in
        Marker(place.name, coordinate: place.coordinate)
            .tag(place)
    }
}
.sheet(item: $selectedPlace) { place in
    PlaceDetailView(place: place)
}
```

---

## Step 6: Create PlaceDetailView

Create `Views/PlaceDetailView.swift`:

**Sections:**
1. **Header** - Name, type badge, photos carousel
2. **Info** - Description, address (reverse geocode later)
3. **Actions** - Get directions, save to My Spots, report
4. **Community** - "X people have been here" (future)

```swift
struct PlaceDetailView: View {
    let place: Place
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                // Photo placeholder
                // Name + type badge
                // Description
                // Action buttons
            }
            .navigationTitle(place.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
```

---

## Step 7: Wire Up Filters

Your filter chips already exist. Connect them to the ViewModel:

```swift
FilterChip(title: "Parks", isSelected: viewModel.selectedFilter == .park) {
    viewModel.selectedFilter = .park
}
```

The `filteredPlaces` computed property handles the rest.

---

## File Checklist

| File | Purpose |
|------|---------|
| `MapTab.swift` | Update to iOS 17 Map API |
| `ViewModels/PlacesViewModel.swift` | Create new |
| `Views/PlaceAnnotationView.swift` | Create new |
| `Views/PlaceDetailView.swift` | Create new |
| `Models/Place.swift` | Already done ✅ |

---

## Testing Checklist

- [ ] Map loads centered on Atlanta
- [ ] Dummy pins appear on map
- [ ] Filter chips show/hide correct pin types
- [ ] Tapping pin opens detail sheet
- [ ] Detail sheet shows place info
- [ ] "All" filter shows all pins

---

## Tips

1. **Start simple** - Get basic `Marker` working before custom `Annotation`
2. **Test on simulator** - Use "Features > Location > Custom Location" to simulate Georgia
3. **Print statements** - Add `print("Loaded \(places.count) places")` to debug
4. **Preview** - Use `#Preview` with sample data to iterate fast

---

## Next Phase Preview

After Map MVP works, Phase 2 adds:
- "Add Pin" button → drop pin on map
- Form to fill in details
- Save as private pin under user
- "My Pins" list in Profile tab

---

## Profile & Privacy Model (Finalized)

See `Models/User.swift` for the updated data model matching your public-by-default spec.
