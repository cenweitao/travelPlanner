import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var store: TravelStore

    private var visitedCities: [String] {
        Array(Set(store.places.map(\.city))).sorted()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    profileHeader
                    statsGrid
                    travelServiceSection
                    favoriteSection
                    footprintSection
                }
                .padding(18)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("我的")
            .navigationDestination(for: DestinationPlace.self) { place in
                PlaceDetailView(place: place)
            }
            .navigationDestination(for: TicketType.self) { type in
                TicketSearchView(initialType: type)
            }
        }
    }

    private var profileHeader: some View {
        HStack(spacing: 14) {
            BrandMark(size: 70)

            VStack(alignment: .leading, spacing: 6) {
                Text("旅行者")
                    .font(.title3.bold())
                    .foregroundStyle(.white)

                Text("正在规划：\(store.trip.title)")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.88))
                    .lineLimit(2)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [AppPalette.primary, AppPalette.lagoon, AppPalette.coral.opacity(0.88)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            ProfileStatView(title: "收藏", value: "\(store.favoritePlaces.count)", systemImage: "heart.fill")
            ProfileStatView(title: "行程天数", value: "\(store.trip.days.count)", systemImage: "calendar")
            ProfileStatView(title: "点位", value: "\(store.trip.days.reduce(0) { $0 + $1.stops.count })", systemImage: "mappin.circle.fill")
            ProfileStatView(title: "日记", value: "\(store.journalEntries.count)", systemImage: "book.pages.fill")
        }
    }

    private var travelServiceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("出行查询")
                .font(.headline)

            HStack(spacing: 12) {
                NavigationLink(value: TicketType.flight) {
                    TravelServiceCard(title: "机票查询", subtitle: "按出发地、目的地和日期筛选", systemImage: TicketType.flight.systemImage, tint: Color(red: 0.08, green: 0.45, blue: 0.54))
                }
                .buttonStyle(.plain)

                NavigationLink(value: TicketType.train) {
                    TravelServiceCard(title: "火车票查询", subtitle: "高铁和动车样例结果", systemImage: TicketType.train.systemImage, tint: Color(red: 0.76, green: 0.47, blue: 0.08))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private var favoriteSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("我的收藏")
                .font(.headline)

            if store.favoritePlaces.isEmpty {
                Text("还没有收藏地点。")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(store.favoritePlaces) { place in
                    NavigationLink(value: place) {
                        HStack {
                            Image(systemName: place.category.systemImage)
                                .foregroundStyle(place.category.tint)
                                .frame(width: 28)

                            VStack(alignment: .leading, spacing: 3) {
                                Text(place.name)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.primary)

                                Text(place.summary)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption.bold())
                                .foregroundStyle(.tertiary)
                        }
                        .padding(.vertical, 6)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private var footprintSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("旅行足迹")
                .font(.headline)

            HStack(spacing: 10) {
                ForEach(visitedCities, id: \.self) { city in
                    Label(city, systemImage: "location.fill")
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(Capsule().fill(AppPalette.primary.opacity(0.14)))
                        .foregroundStyle(AppPalette.primary)
                }
            }

            Text("足迹先基于本地行程和收藏生成，之后可以接入登录同步。")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }
}

private struct ProfileStatView: View {
    var title: String
    var value: String
    var systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(AppPalette.primary)

            Text(value)
                .font(.title2.bold())

            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color(.secondarySystemGroupedBackground), AppPalette.mist],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }
}

private struct TravelServiceCard: View {
    var title: String
    var subtitle: String
    var systemImage: String
    var tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: systemImage)
                .font(.title3.bold())
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(Circle().fill(tint))

            Text(title)
                .font(.subheadline.bold())
                .foregroundStyle(.primary)

            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, minHeight: 128, alignment: .topLeading)
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.tertiarySystemGroupedBackground)))
    }
}

private struct TicketSearchView: View {
    @EnvironmentObject private var store: TravelStore

    @State private var selectedType: TicketType
    @State private var origin: String
    @State private var destination: String
    @State private var departureDate: Date

    init(initialType: TicketType) {
        _selectedType = State(initialValue: initialType)
        _origin = State(initialValue: "上海")
        _destination = State(initialValue: initialType == .flight ? "北京" : "杭州")
        _departureDate = State(initialValue: SampleData.ticketDate(month: 6, day: initialType == .flight ? 12 : 13))
    }

    private var results: [TransportTicket] {
        store.searchTickets(type: selectedType, origin: origin, destination: destination, departureDate: departureDate)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                filterCard
                resultSummary

                if results.isEmpty {
                    emptyState
                } else {
                    LazyVStack(spacing: 12) {
                        ForEach(results) { ticket in
                            TicketRow(ticket: ticket)
                        }
                    }
                }
            }
            .padding(18)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(selectedType.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var filterCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Picker("票种", selection: $selectedType) {
                ForEach(TicketType.allCases) { type in
                    Label(type.rawValue, systemImage: type.systemImage)
                        .tag(type)
                }
            }
            .pickerStyle(.segmented)

            HStack(spacing: 12) {
                ticketCityPicker(title: "出发地", selection: $origin)

                Button {
                    let oldOrigin = origin
                    origin = destination
                    destination = oldOrigin
                } label: {
                    Image(systemName: "arrow.left.arrow.right")
                        .font(.headline)
                        .frame(width: 42, height: 42)
                        .background(Circle().fill(Color(.tertiarySystemGroupedBackground)))
                }
                .buttonStyle(.plain)

                ticketCityPicker(title: "目的地", selection: $destination)
            }

            DatePicker("出发日期", selection: $departureDate, displayedComponents: .date)
                .datePickerStyle(.compact)
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private var resultSummary: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("\(origin) → \(destination)")
                    .font(.headline)
                Text(results.isEmpty ? "当前条件下暂无样例班次" : "共找到 \(results.count) 条可选结果")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
    }

    private var emptyState: some View {
        VStack(spacing: 10) {
            Image(systemName: selectedType.systemImage)
                .font(.system(size: 30))
                .foregroundStyle(.secondary)

            Text("当前没有匹配结果")
                .font(.headline)

            Text("可以换一个日期，或调整出发地和目的地。")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private func ticketCityPicker(title: String, selection: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            Picker(title, selection: selection) {
                ForEach(store.ticketCities, id: \.self) { city in
                    Text(city).tag(city)
                }
            }
            .pickerStyle(.menu)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color(.tertiarySystemGroupedBackground)))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct TicketRow: View {
    var ticket: TransportTicket

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(ticket.number)
                        .font(.headline)
                    Text(ticket.provider)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text("¥\(ticket.price)")
                    .font(.title3.bold())
                    .foregroundStyle(Color(red: 0.78, green: 0.29, blue: 0.17))
            }

            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(ticket.departureTime)
                        .font(.title3.bold())
                    Text(ticket.origin)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(spacing: 4) {
                    Text(ticket.duration)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Image(systemName: ticket.type.systemImage)
                        .foregroundStyle(.tertiary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(ticket.arrivalTime)
                        .font(.title3.bold())
                    Text(ticket.destination)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            HStack(spacing: 8) {
                Label(ticket.seatInfo, systemImage: "ticket")
                Label("余票 \(ticket.remainingCount)", systemImage: "person.2.fill")
            }
            .font(.caption.weight(.medium))
            .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }
}
