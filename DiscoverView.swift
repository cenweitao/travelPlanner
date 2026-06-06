import SwiftUI

struct DiscoverView: View {
    @EnvironmentObject private var store: TravelStore
    @State private var showingFavoritesOnly = false
    @State private var displayedCount = 10

    private let initialPageSize = 10
    private let pageSize = 5

    private var visiblePlaces: [DestinationPlace] {
        let places = store.filteredPlaces
        guard showingFavoritesOnly else { return places }
        return places.filter { store.favoriteIDs.contains($0.id) }
    }

    private var pagedVisiblePlaces: [DestinationPlace] {
        Array(visiblePlaces.prefix(displayedCount))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    discoverHeader
                    themeRoutesSection
                    categoryPicker
                    resultHeader

                    LazyVStack(spacing: 14) {
                        ForEach(Array(pagedVisiblePlaces.enumerated()), id: \.element.id) { index, place in
                            NavigationLink(value: place) {
                                PlaceCardView(place: place, isFavorite: store.isFavorite(place), rank: store.rank(for: place))
                            }
                            .buttonStyle(.plain)
                            .onAppear {
                                loadMoreIfNeeded(currentIndex: index)
                            }
                        }

                        if displayedCount < visiblePlaces.count {
                            HStack(spacing: 10) {
                                ProgressView()
                                Text("正在加载更多地点...")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                        }
                    }
                }
                .padding(18)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("探索")
            .searchable(text: $store.searchText, prompt: "搜索城市、景点、美食")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingFavoritesOnly.toggle()
                    } label: {
                        Image(systemName: showingFavoritesOnly ? "heart.fill" : "heart")
                    }
                    .accessibilityLabel(showingFavoritesOnly ? "显示全部" : "只看收藏")
                }
            }
            .navigationDestination(for: DestinationPlace.self) { place in
                PlaceDetailView(place: place)
            }
            .navigationDestination(for: TripThemeRoute.self) { route in
                ThemeRouteDetailView(route: route)
            }
            .onAppear {
                resetPagination()
            }
            .onChange(of: showingFavoritesOnly) {
                resetPagination()
            }
            .onChange(of: store.searchText) {
                resetPagination()
            }
            .onChange(of: store.selectedCategory) {
                resetPagination()
            }
        }
    }

    private var discoverHeader: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack(alignment: .leading, spacing: 10) {
                Text("把想去的地方先收进来")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                Text("从推荐点位开始筛选，收藏后可以加入每日行程，并在地图里查看路线是否顺路。")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.88))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)

            BrandMark(size: 68)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            AppPalette.primary,
                            AppPalette.lagoon,
                            AppPalette.coral.opacity(0.92)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

    private var categoryPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                CategoryChip(title: "全部", systemImage: "square.grid.2x2", isSelected: store.selectedCategory == nil) {
                    store.selectedCategory = nil
                }

                ForEach(PlaceCategory.allCases) { category in
                    CategoryChip(
                        title: category.rawValue,
                        systemImage: category.systemImage,
                        isSelected: store.selectedCategory == category
                    ) {
                        store.selectedCategory = category
                    }
                }
            }
        }
    }

    private var resultHeader: some View {
        HStack {
            Text(showingFavoritesOnly ? "我的收藏" : "推荐点位")
                .font(.headline)

            Spacer()

            Text("已显示 \(pagedVisiblePlaces.count) / \(visiblePlaces.count) 个地点")
                .font(.footnote.weight(.medium))
                .foregroundStyle(.secondary)
        }
    }

    private func resetPagination() {
        displayedCount = min(initialPageSize, visiblePlaces.count)
    }

    private func loadMoreIfNeeded(currentIndex: Int) {
        guard displayedCount < visiblePlaces.count else { return }
        let thresholdIndex = max(0, pagedVisiblePlaces.count - 3)
        guard currentIndex >= thresholdIndex else { return }

        displayedCount = min(displayedCount + pageSize, visiblePlaces.count)
    }

    private var themeRoutesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("主题路线")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(store.themeRoutes) { route in
                        NavigationLink(value: route) {
                            ThemeRouteCard(route: route)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

private struct CategoryChip: View {
    var title: String
    var systemImage: String
    var isSelected: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .foregroundStyle(isSelected ? .white : .primary)
                .background(
                    Capsule()
                        .fill(isSelected ? AppPalette.primary : Color(.secondarySystemGroupedBackground))
                )
        }
        .buttonStyle(.plain)
    }
}

private struct PlaceCardView: View {
    var place: DestinationPlace
    var isFavorite: Bool
    var rank: Int?

    var body: some View {
        HStack(spacing: 14) {
            coverImage
                .frame(width: 66, height: 66)

            VStack(alignment: .leading, spacing: 7) {
                HStack(alignment: .firstTextBaseline) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 8) {
                            Text(place.name)
                                .font(.headline)
                                .foregroundStyle(.primary)

                            if let rank {
                                Text("TOP \(rank)")
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Capsule().fill(AppPalette.gold.opacity(0.22)))
                                    .foregroundStyle(AppPalette.ink)
                            }
                        }
                    }

                    Spacer()

                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.subheadline)
                        .foregroundStyle(isFavorite ? .red : .secondary)
                }

                Text(place.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                HStack(spacing: 8) {
                    Label(place.category.rawValue, systemImage: place.category.systemImage)
                    Label(String(format: "%.1f", place.rating), systemImage: "star.fill")
                    Text(place.recommendedDuration)
                }
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
        )
    }

    private var coverImage: some View {
        Group {
            if let imageURL = place.imageURL, let url = URL(string: imageURL) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()

                    case .empty:
                        loadingPlaceholder

                    case .failure:
                        fallbackIcon

                    @unknown default:
                        fallbackIcon
                    }
                }
            } else {
                fallbackIcon
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var loadingPlaceholder: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(place.category.tint.opacity(0.14))

            ProgressView()
                .tint(place.category.tint)
        }
    }

    private var fallbackIcon: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(place.category.tint.opacity(0.16))

            Image(systemName: place.category.systemImage)
                .font(.title2.weight(.semibold))
                .foregroundStyle(place.category.tint)
        }
    }
}

private struct ThemeRouteCard: View {
    var route: TripThemeRoute

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: route.systemImage)
                .font(.title2.bold())
                .foregroundStyle(.white)
                .frame(width: 46, height: 46)
                .background(Circle().fill(route.tint))

            Text(route.name)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(.primary)

            Text(route.tagline)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)

            Text("\(route.placeIDs.count) 个地点")
                .font(.caption.weight(.semibold))
                .foregroundStyle(route.tint)
        }
        .padding(14)
        .frame(width: 148, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
    }
}
