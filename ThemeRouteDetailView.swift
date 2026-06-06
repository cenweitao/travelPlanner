import SwiftUI

struct ThemeRouteDetailView: View {
    @EnvironmentObject private var store: TravelStore
    @State private var showingDayPicker = false

    var route: TripThemeRoute

    private var places: [DestinationPlace] {
        route.placeIDs.compactMap { store.place(for: $0) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                themeHero

                Button {
                    showingDayPicker = true
                } label: {
                    Label("一键加入行程", systemImage: "calendar.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(route.tint)

                Text("包含地点")
                    .font(.headline)
                    .padding(.top, 4)

                LazyVStack(spacing: 14) {
                    ForEach(Array(places.enumerated()), id: \.element.id) { index, place in
                        NavigationLink(value: place) {
                            ThemePlaceRow(index: index + 1, place: place)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(18)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(route.name)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: DestinationPlace.self) { place in
            PlaceDetailView(place: place)
        }
        .confirmationDialog("加入哪一天？", isPresented: $showingDayPicker, titleVisibility: .visible) {
            ForEach(store.trip.days) { day in
                Button("第 \(day.dayNumber) 天：\(day.title)") {
                    places.forEach { store.add($0, to: day.id) }
                }
            }
        }
    }

    private var themeHero: some View {
        HStack(spacing: 16) {
            Image(systemName: route.systemImage)
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 68, height: 68)
                .background(Circle().fill(route.tint))

            VStack(alignment: .leading, spacing: 6) {
                Text(route.name)
                    .font(.title2.bold())

                Text(route.tagline)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                Text("\(places.count) 个推荐地点")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(route.tint)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }
}

private struct ThemePlaceRow: View {
    var index: Int
    var place: DestinationPlace

    var body: some View {
        HStack(spacing: 14) {
            Text("\(index)")
                .font(.caption.bold())
                .foregroundStyle(.white)
                .frame(width: 28, height: 28)
                .background(Circle().fill(place.category.tint))

            VStack(alignment: .leading, spacing: 5) {
                Text(place.name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(place.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                HStack(spacing: 8) {
                    Label(place.category.rawValue, systemImage: place.category.systemImage)
                    Label(String(format: "%.1f", place.rating), systemImage: "star.fill")
                }
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }
}
