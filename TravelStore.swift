import Combine
import CoreLocation
import Foundation
import SwiftUI

@MainActor
final class TravelStore: ObservableObject {
    @Published var places: [DestinationPlace] = SampleData.places
    @Published var favoriteIDs: Set<DestinationPlace.ID> = [
        SampleData.sensojiID,
        SampleData.tsukijiID,
        SampleData.shibuyaSkyID
    ]
    @Published var trip: Trip = SampleData.trip
    @Published var packingItems: [PackingItem] = SampleData.packingItems
    @Published var journalEntries: [JournalEntry] = SampleData.journalEntries
    @Published var transportTickets: [TransportTicket] = SampleData.transportTickets
    @Published var themeRoutes: [TripThemeRoute] = SampleData.themeRoutes
    @Published var searchText = ""
    @Published var selectedCategory: PlaceCategory?
    @Published var isLoadingBootstrap = false
    @Published var apiErrorMessage: String?

    private var hasLoadedBootstrap = false

    private let baseURL: URL
    private let userKey = "demo-user"

    init() {
        let baseURLString = (Bundle.main.object(forInfoDictionaryKey: "TRAVEL_API_BASE_URL") as? String)
            ?? "http://127.0.0.1:8080/api/v1"
        self.baseURL = URL(string: baseURLString) ?? URL(string: "http://127.0.0.1:8080/api/v1")!
    }

    var filteredPlaces: [DestinationPlace] {
        let trimmedQuery = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        return places.filter { place in
            let matchesCategory = selectedCategory == nil || place.category == selectedCategory
            guard matchesCategory else { return false }

            guard !trimmedQuery.isEmpty else { return true }
            let searchableText = ([place.name, place.city, place.summary] + place.tags).joined(separator: " ")
            return searchableText.localizedCaseInsensitiveContains(trimmedQuery)
        }
    }

    var favoritePlaces: [DestinationPlace] {
        places.filter { favoriteIDs.contains($0.id) }
    }

    var rankedPlaces: [DestinationPlace] {
        places.sorted {
            if $0.rating == $1.rating {
                return $0.name.localizedCompare($1.name) == .orderedAscending
            }
            return $0.rating > $1.rating
        }
    }

    var packingProgress: Double {
        guard !packingItems.isEmpty else { return 0 }
        let packedCount = packingItems.filter(\.isPacked).count
        return Double(packedCount) / Double(packingItems.count)
    }

    var ticketCities: [String] {
        Array(Set(transportTickets.flatMap { [$0.origin, $0.destination] })).sorted()
    }

    func loadBootstrapIfNeeded() async {
        guard !hasLoadedBootstrap else { return }
        await refreshBootstrap()
    }

    func refreshBootstrap() async {
        isLoadingBootstrap = true
        apiErrorMessage = nil
        defer { isLoadingBootstrap = false }

        do {
            let response = try await fetchBootstrap()
            applyBootstrap(response)
            hasLoadedBootstrap = true
        } catch {
            apiErrorMessage = "加载服务数据失败，已回退到本地样例。\n\(error.localizedDescription)"
        }
    }

    func place(for id: DestinationPlace.ID) -> DestinationPlace? {
        places.first { $0.id == id }
    }

    func rank(for place: DestinationPlace) -> Int? {
        rankedPlaces.firstIndex(where: { $0.id == place.id }).map { $0 + 1 }
    }

    func isFavorite(_ place: DestinationPlace) -> Bool {
        favoriteIDs.contains(place.id)
    }

    func toggleFavorite(_ place: DestinationPlace) {
        let isRemoving = favoriteIDs.contains(place.id)

        if favoriteIDs.contains(place.id) {
            favoriteIDs.remove(place.id)
        } else {
            favoriteIDs.insert(place.id)
        }

        Task {
            do {
                if isRemoving {
                    try await removeFavorite(placeID: place.id)
                } else {
                    try await addFavorite(placeID: place.id)
                }
            } catch {
                if isRemoving {
                    favoriteIDs.insert(place.id)
                } else {
                    favoriteIDs.remove(place.id)
                }
                apiErrorMessage = "更新收藏失败：\(error.localizedDescription)"
            }
        }
    }

    func add(_ place: DestinationPlace, to dayID: ItineraryDay.ID) {
        var updatedTrip = trip
        guard let dayIndex = updatedTrip.days.firstIndex(where: { $0.id == dayID }) else { return }
        guard !updatedTrip.days[dayIndex].stops.contains(where: { $0.placeID == place.id }) else { return }

        let nextPeriod = period(forStopCount: updatedTrip.days[dayIndex].stops.count)
        let stop = ItineraryStop(placeID: place.id, period: nextPeriod, note: "从收藏加入，可继续调整顺序。")
        updatedTrip.days[dayIndex].stops.append(stop)
        trip = updatedTrip
    }

    func removeStop(_ stopID: ItineraryStop.ID, from dayID: ItineraryDay.ID) {
        var updatedTrip = trip
        guard let dayIndex = updatedTrip.days.firstIndex(where: { $0.id == dayID }) else { return }
        updatedTrip.days[dayIndex].stops.removeAll { $0.id == stopID }
        trip = updatedTrip
    }

    func optimize(dayID: ItineraryDay.ID) {
        var updatedTrip = trip
        guard let dayIndex = updatedTrip.days.firstIndex(where: { $0.id == dayID }) else { return }
        let stops = updatedTrip.days[dayIndex].stops
        guard stops.count > 2 else { return }

        var remaining = stops
        var ordered = [remaining.removeFirst()]

        while let current = ordered.last, !remaining.isEmpty {
            let nextIndex = remaining.indices.min { left, right in
                distance(from: current, to: remaining[left]) < distance(from: current, to: remaining[right])
            }
            guard let nextIndex else { break }
            ordered.append(remaining.remove(at: nextIndex))
        }

        updatedTrip.days[dayIndex].stops = ordered
        trip = updatedTrip
    }

    func addJournalEntry(title: String, content: String, moodSymbol: String) {
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanedContent = content.trimmingCharacters(in: .whitespacesAndNewlines)

        let payloadTitle = cleanedTitle.isEmpty ? "新的旅行片段" : cleanedTitle
        let payloadContent = cleanedContent.isEmpty ? "今天先留一个空白，晚点再补上细节。" : cleanedContent

        Task {
            do {
                let created = try await createJournalEntry(
                    title: payloadTitle,
                    content: payloadContent,
                    moodSymbol: moodSymbol
                )
                journalEntries.insert(created, at: 0)
            } catch {
                apiErrorMessage = "保存日记失败：\(error.localizedDescription)"
            }
        }
    }

    func setPackingItemPacked(itemID: PackingItem.ID, isPacked: Bool) {
        guard let index = packingItems.firstIndex(where: { $0.id == itemID }) else { return }

        let previousValue = packingItems[index].isPacked
        packingItems[index].isPacked = isPacked

        Task {
            do {
                try await updatePackingItem(itemID: itemID, packed: isPacked)
            } catch {
                if let rollbackIndex = packingItems.firstIndex(where: { $0.id == itemID }) {
                    packingItems[rollbackIndex].isPacked = previousValue
                }
                apiErrorMessage = "更新打包项失败：\(error.localizedDescription)"
            }
        }
    }

    func searchTickets(type: TicketType, origin: String, destination: String, departureDate: Date) -> [TransportTicket] {
        transportTickets
            .filter {
                $0.type == type &&
                $0.origin == origin &&
                $0.destination == destination &&
                Calendar.current.isDate($0.departureDate, inSameDayAs: departureDate)
            }
            .sorted {
                if $0.price == $1.price {
                    return $0.departureTime < $1.departureTime
                }
                return $0.price < $1.price
            }
    }

    private func period(forStopCount count: Int) -> DayPeriod {
        switch count {
        case 0: .morning
        case 1: .afternoon
        default: .evening
        }
    }

    private func distance(from origin: ItineraryStop, to target: ItineraryStop) -> CLLocationDistance {
        guard
            let originPlace = place(for: origin.placeID),
            let targetPlace = place(for: target.placeID)
        else { return .greatestFiniteMagnitude }

        let originLocation = CLLocation(latitude: originPlace.latitude, longitude: originPlace.longitude)
        let targetLocation = CLLocation(latitude: targetPlace.latitude, longitude: targetPlace.longitude)
        return originLocation.distance(from: targetLocation)
    }

    private func fetchBootstrap() async throws -> ApiBootstrapResponse {
        var components = URLComponents(url: baseURL.appending(path: "bootstrap"), resolvingAgainstBaseURL: false)
        components?.queryItems = [URLQueryItem(name: "userKey", value: userKey)]

        guard let url = components?.url else {
            throw ApiError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 15

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)

        let decoder = JSONDecoder()
        return try decoder.decode(ApiBootstrapResponse.self, from: data)
    }

    private func addFavorite(placeID: UUID) async throws {
        var components = URLComponents(url: baseURL.appending(path: "favorites/\(placeID.uuidString)"), resolvingAgainstBaseURL: false)
        components?.queryItems = [URLQueryItem(name: "userKey", value: userKey)]

        guard let url = components?.url else {
            throw ApiError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = 15

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)
    }

    private func removeFavorite(placeID: UUID) async throws {
        var components = URLComponents(url: baseURL.appending(path: "favorites/\(placeID.uuidString)"), resolvingAgainstBaseURL: false)
        components?.queryItems = [URLQueryItem(name: "userKey", value: userKey)]

        guard let url = components?.url else {
            throw ApiError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.timeoutInterval = 15

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)
    }

    private func updatePackingItem(itemID: UUID, packed: Bool) async throws {
        let url = baseURL.appending(path: "packing-items/\(itemID.uuidString)")

        var request = URLRequest(url: url)
        request.httpMethod = "PATCH"
        request.timeoutInterval = 15
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(["packed": packed])

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)
    }

    private func createJournalEntry(title: String, content: String, moodSymbol: String) async throws -> JournalEntry {
        let url = baseURL.appending(path: "journal-entries")

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = 15
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(ApiCreateJournalEntryRequest(
            title: title,
            placeName: trip.destination,
            moodSymbol: moodSymbol,
            content: content
        ))

        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response: response, data: data)

        let decoder = JSONDecoder()
        let dto = try decoder.decode(ApiJournalEntryDto.self, from: data)
        return dto.toDomain()
    }

    private func validate(response: URLResponse, data: Data) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ApiError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            let body = String(data: data, encoding: .utf8) ?? ""
            throw ApiError.http(statusCode: httpResponse.statusCode, body: body)
        }
    }

    private func applyBootstrap(_ payload: ApiBootstrapResponse) {
        places = payload.places.map { $0.toDomain() }
        favoriteIDs = Set(payload.favoritePlaceIds.compactMap(UUID.init(uuidString:)))
        trip = payload.trip.toDomain()
        packingItems = payload.packingItems.map { $0.toDomain() }
        journalEntries = payload.journalEntries.map { $0.toDomain() }
        transportTickets = payload.transportTickets.map { $0.toDomain() }
        themeRoutes = payload.themeRoutes.enumerated().map { index, route in
            route.toDomain(index: index)
        }
    }
}

private enum ApiError: LocalizedError {
    case invalidURL
    case invalidResponse
    case http(statusCode: Int, body: String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "接口地址无效"
        case .invalidResponse:
            return "服务响应格式无效"
        case .http(let statusCode, let body):
            if body.isEmpty {
                return "服务请求失败（HTTP \(statusCode)）"
            }
            return "服务请求失败（HTTP \(statusCode)）：\(body)"
        }
    }
}

private struct ApiBootstrapResponse: Decodable {
    let places: [ApiPlaceDto]
    let favoritePlaceIds: [String]
    let trip: ApiTripDto
    let packingItems: [ApiPackingItemDto]
    let journalEntries: [ApiJournalEntryDto]
    let transportTickets: [ApiTransportTicketDto]
    let themeRoutes: [ApiThemeRouteDto]
}

private struct ApiPlaceDto: Decodable {
    let id: String
    let name: String
    let city: String
    let imageUrl: String?
    let galleryImageUrls: [String]
    let category: String
    let summary: String
    let detail: String
    let storySections: [ApiPlaceStorySectionDto]
    let openHours: String
    let recommendedDuration: String
    let address: String
    let rating: Double
    let latitude: Double
    let longitude: Double
    let tags: [String]
    let tips: [String]
    let nearbyTransit: [String]

    func toDomain() -> DestinationPlace {
        DestinationPlace(
            id: UUID(uuidString: id) ?? UUID(),
            name: name,
            city: city,
            imageURL: imageUrl,
            galleryImageURLs: galleryImageUrls,
            category: PlaceCategory(apiValue: category),
            summary: summary,
            detail: detail,
            storySections: storySections.map { $0.toDomain() },
            openHours: openHours,
            recommendedDuration: recommendedDuration,
            address: address,
            rating: rating,
            latitude: latitude,
            longitude: longitude,
            tags: tags,
            tips: tips,
            nearbyTransit: nearbyTransit
        )
    }
}

private struct ApiPlaceStorySectionDto: Decodable {
    let id: String
    let title: String
    let body: String

    func toDomain() -> PlaceStorySection {
        PlaceStorySection(
            id: UUID(uuidString: id) ?? UUID(),
            title: title,
            body: body
        )
    }
}

private struct ApiTripDto: Decodable {
    let id: String
    let title: String
    let destination: String
    let dateRange: String
    let budgetNote: String
    let days: [ApiTripDayDto]

    func toDomain() -> Trip {
        Trip(
            id: UUID(uuidString: id) ?? UUID(),
            title: title,
            destination: destination,
            dateRange: dateRange,
            budgetNote: budgetNote,
            days: days.map { $0.toDomain() }
        )
    }
}

private struct ApiTripDayDto: Decodable {
    let id: String
    let dayNumber: Int
    let title: String
    let weather: String
    let stops: [ApiTripStopDto]

    func toDomain() -> ItineraryDay {
        ItineraryDay(
            id: UUID(uuidString: id) ?? UUID(),
            dayNumber: dayNumber,
            title: title,
            weather: weather,
            stops: stops.map { $0.toDomain() }
        )
    }
}

private struct ApiTripStopDto: Decodable {
    let id: String
    let placeId: String
    let period: String
    let note: String

    func toDomain() -> ItineraryStop {
        ItineraryStop(
            id: UUID(uuidString: id) ?? UUID(),
            placeID: UUID(uuidString: placeId) ?? UUID(),
            period: DayPeriod(apiValue: period),
            note: note
        )
    }
}

private struct ApiPackingItemDto: Decodable {
    let id: String
    let title: String
    let category: String
    let packed: Bool

    func toDomain() -> PackingItem {
        PackingItem(
            id: UUID(uuidString: id) ?? UUID(),
            title: title,
            category: category,
            isPacked: packed
        )
    }
}

private struct ApiJournalEntryDto: Decodable {
    let id: String
    let date: String
    let title: String
    let placeName: String
    let moodSymbol: String
    let content: String

    func toDomain() -> JournalEntry {
        JournalEntry(
            id: UUID(uuidString: id) ?? UUID(),
            date: ApiDateParsers.journalDate(date) ?? Date(),
            title: title,
            placeName: placeName,
            moodSymbol: moodSymbol,
            content: content
        )
    }
}

private struct ApiTransportTicketDto: Decodable {
    let id: String
    let type: String
    let number: String
    let provider: String
    let origin: String
    let destination: String
    let departureDate: String
    let departureTime: String
    let arrivalTime: String
    let duration: String
    let price: Int
    let seatInfo: String
    let remainingCount: Int

    func toDomain() -> TransportTicket {
        TransportTicket(
            id: UUID(uuidString: id) ?? UUID(),
            type: TicketType(apiValue: type),
            number: number,
            provider: provider,
            origin: origin,
            destination: destination,
            departureDate: ApiDateParsers.ticketDate(departureDate) ?? Date(),
            departureTime: departureTime,
            arrivalTime: arrivalTime,
            duration: duration,
            price: price,
            seatInfo: seatInfo,
            remainingCount: remainingCount
        )
    }
}

private struct ApiThemeRouteDto: Decodable {
    let id: String
    let name: String
    let tagline: String
    let systemImage: String
    let placeIds: [String]

    func toDomain(index: Int) -> TripThemeRoute {
        TripThemeRoute(
            id: UUID(uuidString: id) ?? UUID(),
            name: name,
            tagline: tagline,
            systemImage: systemImage,
            tint: RouteTintPalette.color(for: index),
            placeIDs: placeIds.compactMap(UUID.init(uuidString:))
        )
    }
}

private struct ApiCreateJournalEntryRequest: Encodable {
    let title: String
    let placeName: String
    let moodSymbol: String
    let content: String
}

private enum ApiDateParsers {
    static func ticketDate(_ value: String) -> Date? {
        let ticketFormatter = DateFormatter()
        ticketFormatter.calendar = Calendar(identifier: .gregorian)
        ticketFormatter.locale = Locale(identifier: "en_US_POSIX")
        ticketFormatter.dateFormat = "yyyy-MM-dd"
        return ticketFormatter.date(from: value)
    }

    static func journalDate(_ value: String) -> Date? {
        let isoFormatter = ISO8601DateFormatter()
        if let directISO = isoFormatter.date(from: value) {
            return directISO
        }

        let fallbackFormatter = DateFormatter()
        fallbackFormatter.calendar = Calendar(identifier: .gregorian)
        fallbackFormatter.locale = Locale(identifier: "en_US_POSIX")
        fallbackFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        fallbackFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        if let fallback = fallbackFormatter.date(from: value) {
            return fallback
        }

        fallbackFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return fallbackFormatter.date(from: value)
    }
}

private enum RouteTintPalette {
    private static let colors: [Color] = [
        AppPalette.primary,
        AppPalette.gold,
        AppPalette.coral,
        AppPalette.lagoon,
        Color(red: 0.43, green: 0.34, blue: 0.72)
    ]

    static func color(for index: Int) -> Color {
        colors[index % colors.count]
    }
}

private extension PlaceCategory {
    init(apiValue: String) {
        switch apiValue {
        case "landmark":
            self = .landmark
        case "food":
            self = .food
        case "culture":
            self = .culture
        case "nature":
            self = .nature
        case "stayArea":
            self = .stayArea
        default:
            self = .landmark
        }
    }
}

private extension DayPeriod {
    init(apiValue: String) {
        switch apiValue {
        case "morning":
            self = .morning
        case "afternoon":
            self = .afternoon
        case "evening":
            self = .evening
        default:
            self = .morning
        }
    }
}

private extension TicketType {
    init(apiValue: String) {
        switch apiValue {
        case "train":
            self = .train
        default:
            self = .flight
        }
    }
}
