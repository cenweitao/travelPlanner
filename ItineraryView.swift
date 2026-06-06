import SwiftUI

struct ItineraryView: View {
    @EnvironmentObject private var store: TravelStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    TripHeaderView(trip: store.trip, stopCount: totalStopCount)

                    ForEach(store.trip.days) { day in
                        NavigationLink {
                            DayPlanView(dayID: day.id)
                        } label: {
                            DayCardView(day: day, places: places(for: day))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(18)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("行程")
        }
    }

    private var totalStopCount: Int {
        store.trip.days.reduce(0) { $0 + $1.stops.count }
    }

    private func places(for day: ItineraryDay) -> [DestinationPlace] {
        day.stops.compactMap { store.place(for: $0.placeID) }
    }
}

struct DayPlanView: View {
    @EnvironmentObject private var store: TravelStore

    var dayID: ItineraryDay.ID

    private var day: ItineraryDay? {
        store.trip.days.first { $0.id == dayID }
    }

    var body: some View {
        ScrollView {
            if let day {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("第 \(day.dayNumber) 天")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.secondary)

                        Text(day.title)
                            .font(.title2.bold())

                        Label(day.weather, systemImage: "cloud.sun.fill")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(18)
                    .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))

                    if let alert = day.weatherAlert {
                        WeatherAlertCard(alert: alert, weather: day.weather)
                    }

                    LazyVStack(spacing: 14) {
                        ForEach(Array(day.stops.enumerated()), id: \.element.id) { index, stop in
                            if let place = store.place(for: stop.placeID) {
                                TimelineStopRow(
                                    index: index + 1,
                                    stop: stop,
                                    place: place,
                                    onDelete: {
                                        store.removeStop(stop.id, from: day.id)
                                    }
                                )
                            }
                        }
                    }
                }
                .padding(18)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("每日安排")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    store.optimize(dayID: dayID)
                } label: {
                    Image(systemName: "wand.and.stars")
                }
                .disabled((day?.stops.count ?? 0) < 3)
                .accessibilityLabel("优化路线")

                Menu {
                    if store.favoritePlaces.isEmpty {
                        Text("还没有收藏地点")
                    } else {
                        ForEach(store.favoritePlaces) { place in
                            Button(place.name) {
                                store.add(place, to: dayID)
                            }
                        }
                    }
                } label: {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("添加地点")
            }
        }
    }
}

private struct TripHeaderView: View {
    var trip: Trip
    var stopCount: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(trip.destination)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppPalette.primary)

                    Text(trip.title)
                        .font(.largeTitle.bold())
                        .lineLimit(2)
                }

                Spacer()

                BrandMark(size: 56)
            }

            HStack(spacing: 12) {
                StatPill(title: "日期", value: trip.dateRange)
                StatPill(title: "地点", value: "\(stopCount) 个")
            }

            Text(trip.budgetNote)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            AppPalette.mist,
                            Color(.secondarySystemGroupedBackground),
                            AppPalette.gold.opacity(0.14)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }
}

private struct DayCardView: View {
    var day: ItineraryDay
    var places: [DestinationPlace]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("第 \(day.dayNumber) 天")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.secondary)

                    Text(day.title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(.tertiary)
            }

            HStack(spacing: 8) {
                ForEach(places.prefix(4)) { place in
                    Label(place.name, systemImage: place.category.systemImage)
                        .font(.caption.weight(.semibold))
                        .lineLimit(1)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 7)
                        .foregroundStyle(place.category.tint)
                        .background(Capsule().fill(place.category.tint.opacity(0.13)))
                }
            }

            Label(day.weather, systemImage: "cloud.sun")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }
}

private struct TimelineStopRow: View {
    var index: Int
    var stop: ItineraryStop
    var place: DestinationPlace
    var onDelete: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(spacing: 6) {
                Text("\(index)")
                    .font(.footnote.bold())
                    .foregroundStyle(.white)
                    .frame(width: 30, height: 30)
                    .background(Circle().fill(place.category.tint))

                Rectangle()
                    .fill(place.category.tint.opacity(0.25))
                    .frame(width: 2, height: 58)
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) {
                    Text(stop.period.rawValue)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(place.category.tint)

                    Spacer()

                    Button(role: .destructive, action: onDelete) {
                        Image(systemName: "trash")
                    }
                    .buttonStyle(.borderless)
                    .font(.caption)
                }

                Text(place.name)
                    .font(.headline)

                Text(stop.note)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Label(place.recommendedDuration, systemImage: "clock")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
        }
    }
}

private struct WeatherAlertCard: View {
    var alert: WeatherAlert
    var weather: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: alert.systemImage)
                .font(.title2)
                .foregroundStyle(alert.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text("天气提醒")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(alert.tintColor)
                Text(alert.message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(weather)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }

            Spacer()
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(alert.tintColor.opacity(0.10)))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(alert.tintColor.opacity(0.25), lineWidth: 1)
        )
    }
}

private struct StatPill: View {
    var title: String
    var value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            Text(value)
                .font(.subheadline.weight(.bold))
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color(.tertiarySystemGroupedBackground)))
    }
}
