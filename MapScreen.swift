import MapKit
import SwiftUI

struct MapScreen: View {
    @EnvironmentObject private var store: TravelStore
    @State private var selectedDayID: ItineraryDay.ID?
    @State private var camera: MapCameraPosition = .automatic

    private var selectedDay: ItineraryDay? {
        guard let selectedDayID else { return store.trip.days.first }
        return store.trip.days.first { $0.id == selectedDayID }
    }

    private var selectedPlaces: [DestinationPlace] {
        guard let selectedDay else { return [] }
        return selectedDay.stops.compactMap { store.place(for: $0.placeID) }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if !store.trip.days.isEmpty {
                    Picker("日期", selection: $selectedDayID) {
                        ForEach(store.trip.days) { day in
                            Text("第\(day.dayNumber)天")
                                .tag(Optional(day.id))
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding([.horizontal, .top], 16)
                    .padding(.bottom, 10)
                }

                Map(position: $camera) {
                    ForEach(selectedPlaces) { place in
                        Marker(place.name, systemImage: place.category.systemImage, coordinate: place.coordinate)
                            .tint(place.category.tint)
                    }
                }
                .mapStyle(.standard(elevation: .realistic))
                .safeAreaInset(edge: .bottom) {
                    routeSummary
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("地图")
            .onAppear {
                selectedDayID = selectedDayID ?? store.trip.days.first?.id
                updateCamera()
            }
            .onChange(of: selectedDayID) {
                updateCamera()
            }
        }
    }

    private var routeSummary: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(selectedDay?.title ?? "今日路线")
                        .font(.headline)

                    Text("\(selectedPlaces.count) 个点位，按当天顺序展示")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    if let selectedDay {
                        store.optimize(dayID: selectedDay.id)
                        updateCamera()
                    }
                } label: {
                    Image(systemName: "wand.and.stars")
                }
                .buttonStyle(.borderedProminent)
                .disabled((selectedDay?.stops.count ?? 0) < 3)
                .accessibilityLabel("优化路线")
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(Array(selectedPlaces.enumerated()), id: \.element.id) { index, place in
                        HStack(spacing: 8) {
                            Text("\(index + 1)")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .frame(width: 22, height: 22)
                                .background(Circle().fill(place.category.tint))

                            Text(place.name)
                                .font(.subheadline.weight(.semibold))
                                .lineLimit(1)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Capsule().fill(Color(.secondarySystemGroupedBackground)))
                    }
                }
            }
        }
        .padding(16)
        .background(.ultraThinMaterial)
    }

    private func updateCamera() {
        let region = Self.region(for: selectedPlaces)
        withAnimation(.easeInOut(duration: 0.35)) {
            camera = .region(region)
        }
    }

    private static func region(for places: [DestinationPlace]) -> MKCoordinateRegion {
        guard let first = places.first else {
            return MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 35.6764, longitude: 139.6500),
                span: MKCoordinateSpan(latitudeDelta: 0.12, longitudeDelta: 0.12)
            )
        }

        var minLatitude = first.latitude
        var maxLatitude = first.latitude
        var minLongitude = first.longitude
        var maxLongitude = first.longitude

        for place in places {
            minLatitude = min(minLatitude, place.latitude)
            maxLatitude = max(maxLatitude, place.latitude)
            minLongitude = min(minLongitude, place.longitude)
            maxLongitude = max(maxLongitude, place.longitude)
        }

        let center = CLLocationCoordinate2D(
            latitude: (minLatitude + maxLatitude) / 2,
            longitude: (minLongitude + maxLongitude) / 2
        )
        let span = MKCoordinateSpan(
            latitudeDelta: max(0.03, (maxLatitude - minLatitude) * 1.8),
            longitudeDelta: max(0.03, (maxLongitude - minLongitude) * 1.8)
        )

        return MKCoordinateRegion(center: center, span: span)
    }
}
