import MapKit
import SwiftUI

struct PlaceDetailView: View {
    @EnvironmentObject private var store: TravelStore
    @State private var showingDayPicker = false
    @State private var showingNavigationOptions = false

    var place: DestinationPlace

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                hero
                if !place.galleryImageURLs.isEmpty {
                    gallerySection
                }
                quickActions
                detailSection
                tipsSection
                if !place.nearbyTransit.isEmpty {
                    transportSection
                }
            }
            .padding(18)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(place.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    store.toggleFavorite(place)
                } label: {
                    Image(systemName: store.isFavorite(place) ? "heart.fill" : "heart")
                }
                .accessibilityLabel(store.isFavorite(place) ? "取消收藏" : "收藏地点")
            }
        }
        .confirmationDialog("加入哪一天？", isPresented: $showingDayPicker, titleVisibility: .visible) {
            ForEach(store.trip.days) { day in
                Button("第 \(day.dayNumber) 天：\(day.title)") {
                    store.add(place, to: day.id)
                }
            }
        }
        .confirmationDialog("选择前往方式", isPresented: $showingNavigationOptions, titleVisibility: .visible) {
            ForEach(NavigationMode.allCases) { mode in
                Button(mode.title) {
                    openDirections(mode: mode)
                }
            }

            Button("取消", role: .cancel) {}
        } message: {
            Text("将使用 Apple 地图前往 \(place.name)")
        }
    }

    private var hero: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            place.category.tint.opacity(0.95),
                            place.category.tint.opacity(0.48),
                            Color(red: 0.08, green: 0.45, blue: 0.54).opacity(0.55)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 230)

            Image(systemName: place.category.systemImage)
                .font(.system(size: 84, weight: .bold))
                .foregroundStyle(.white.opacity(0.22))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .padding(26)

            VStack(alignment: .leading, spacing: 10) {
                Text(place.city)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.82))

                Text(place.name)
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                    .lineLimit(2)

                HStack(spacing: 10) {
                    Label(String(format: "%.1f", place.rating), systemImage: "star.fill")
                    Label(place.recommendedDuration, systemImage: "clock.fill")
                }
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.white.opacity(0.9))
            }
            .padding(22)
        }
    }

    private var quickActions: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Button {
                    store.toggleFavorite(place)
                } label: {
                    Label(store.isFavorite(place) ? "已收藏" : "收藏", systemImage: store.isFavorite(place) ? "heart.fill" : "heart")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button {
                    showingDayPicker = true
                } label: {
                    Label("加入行程", systemImage: "calendar.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }

            Button {
                showingNavigationOptions = true
            } label: {
                Label("去这里", systemImage: "location.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(place.category.tint)
        }
    }

    private var detailSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("景点介绍")
                    .font(.headline)

                Text(place.detail)
                    .font(.body)
                    .lineSpacing(4)
                    .foregroundStyle(.primary)
            }

            ForEach(place.storySections) { section in
                VStack(alignment: .leading, spacing: 8) {
                    Label(section.title, systemImage: "text.book.closed.fill")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(place.category.tint)

                    Text(section.body)
                        .font(.subheadline)
                        .lineSpacing(4)
                        .foregroundStyle(.secondary)
                }
                .padding(14)
                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color(.tertiarySystemGroupedBackground)))
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                InfoTile(title: "开放时间", value: place.openHours, systemImage: "clock")
                InfoTile(title: "建议游玩", value: place.recommendedDuration, systemImage: "figure.walk")
                InfoTile(title: "类型", value: place.category.rawValue, systemImage: place.category.systemImage)
                InfoTile(title: "榜单排名", value: rankingText, systemImage: "trophy.fill")
                InfoTile(title: "地址", value: place.address, systemImage: "mappin.and.ellipse")
            }

            FlowLayout(items: place.tags) { tag in
                Text(tag)
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(Capsule().fill(place.category.tint.opacity(0.14)))
                    .foregroundStyle(place.category.tint)
            }
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private var rankingText: String {
        guard let rank = store.rank(for: place) else { return "未上榜" }
        return "第 \(rank) 名"
    }

    private var gallerySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("图片参考")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(place.galleryImageURLs, id: \.self) { imageURL in
                        AsyncImage(url: URL(string: imageURL)) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                            case .empty:
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(place.category.tint.opacity(0.14))
                                    ProgressView()
                                        .tint(place.category.tint)
                                }
                            case .failure:
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(place.category.tint.opacity(0.14))
                                    Image(systemName: place.category.systemImage)
                                        .font(.title.weight(.bold))
                                        .foregroundStyle(place.category.tint)
                                }
                            @unknown default:
                                EmptyView()
                            }
                        }
                        .frame(width: 250, height: 168)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }
                }
            }
        }
    }

    private var tipsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("旅行提醒")
                .font(.headline)

            ForEach(place.tips, id: \.self) { tip in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(place.category.tint)
                    Text(tip)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private var transportSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("周边交通", systemImage: "tram.fill")
                .font(.headline)

            ForEach(place.nearbyTransit, id: \.self) { transit in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "tram.circle.fill")
                        .foregroundStyle(place.category.tint)
                    Text(transit)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }

    private func openDirections(mode: NavigationMode) {
        let destination = MKMapItem(placemark: MKPlacemark(coordinate: place.coordinate))
        destination.name = place.name

        let launchOptions: [String: Any] = [
            MKLaunchOptionsDirectionsModeKey: mode.launchOption
        ]

        MKMapItem.openMaps(with: [.forCurrentLocation(), destination], launchOptions: launchOptions)
    }
}

private enum NavigationMode: String, CaseIterable, Identifiable {
    case walking = "步行"
    case transit = "公共交通"
    case driving = "驾车"

    var id: String { rawValue }

    var title: String { rawValue }

    var launchOption: String {
        switch self {
        case .walking:
            return MKLaunchOptionsDirectionsModeWalking
        case .transit:
            return MKLaunchOptionsDirectionsModeTransit
        case .driving:
            return MKLaunchOptionsDirectionsModeDriving
        }
    }
}

private struct InfoTile: View {
    var title: String
    var value: String
    var systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: systemImage)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            Text(value)
                .font(.subheadline.weight(.semibold))
                .lineLimit(3)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, minHeight: 82, alignment: .topLeading)
        .padding(12)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color(.tertiarySystemGroupedBackground)))
    }
}

private struct FlowLayout<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    var items: Data
    var content: (Data.Element) -> Content

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 78), spacing: 8)], alignment: .leading, spacing: 8) {
            ForEach(Array(items), id: \.self) { item in
                content(item)
            }
        }
    }
}