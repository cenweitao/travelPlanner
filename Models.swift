import CoreLocation
import Foundation
import SwiftUI

enum PlaceCategory: String, CaseIterable, Identifiable, Hashable {
    case landmark = "景点"
    case food = "美食"
    case culture = "文化"
    case nature = "自然"
    case stayArea = "住宿区"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .landmark: "building.columns.fill"
        case .food: "fork.knife"
        case .culture: "books.vertical.fill"
        case .nature: "leaf.fill"
        case .stayArea: "bed.double.fill"
        }
    }

    var tint: Color {
        switch self {
        case .landmark: Color(red: 0.08, green: 0.45, blue: 0.54)
        case .food: Color(red: 0.78, green: 0.29, blue: 0.17)
        case .culture: Color(red: 0.43, green: 0.34, blue: 0.72)
        case .nature: Color(red: 0.14, green: 0.52, blue: 0.33)
        case .stayArea: Color(red: 0.76, green: 0.47, blue: 0.08)
        }
    }
}

enum DayPeriod: String, CaseIterable, Identifiable, Hashable {
    case morning = "上午"
    case afternoon = "下午"
    case evening = "晚上"

    var id: String { rawValue }
}

struct DestinationPlace: Identifiable, Hashable {
    let id: UUID
    var name: String
    var city: String
    var imageURL: String?
    var galleryImageURLs: [String]
    var category: PlaceCategory
    var summary: String
    var detail: String
    var storySections: [PlaceStorySection]
    var openHours: String
    var recommendedDuration: String
    var address: String
    var rating: Double
    var latitude: Double
    var longitude: Double
    var tags: [String]
    var tips: [String]
    var nearbyTransit: [String]

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

struct PlaceStorySection: Identifiable, Hashable {
    let id: UUID
    var title: String
    var body: String

    init(id: UUID = UUID(), title: String, body: String) {
        self.id = id
        self.title = title
        self.body = body
    }
}

struct ItineraryStop: Identifiable, Hashable {
    let id: UUID
    var placeID: DestinationPlace.ID
    var period: DayPeriod
    var note: String

    init(id: UUID = UUID(), placeID: DestinationPlace.ID, period: DayPeriod, note: String) {
        self.id = id
        self.placeID = placeID
        self.period = period
        self.note = note
    }
}

struct ItineraryDay: Identifiable, Hashable {
    let id: UUID
    var dayNumber: Int
    var title: String
    var weather: String
    var stops: [ItineraryStop]
}

struct Trip: Identifiable, Hashable {
    let id: UUID
    var title: String
    var destination: String
    var dateRange: String
    var budgetNote: String
    var days: [ItineraryDay]
}

struct PackingItem: Identifiable, Hashable {
    let id: UUID
    var title: String
    var category: String
    var isPacked: Bool

    init(id: UUID = UUID(), title: String, category: String, isPacked: Bool = false) {
        self.id = id
        self.title = title
        self.category = category
        self.isPacked = isPacked
    }
}

struct JournalEntry: Identifiable, Hashable {
    let id: UUID
    var date: Date
    var title: String
    var placeName: String
    var moodSymbol: String
    var content: String

    init(id: UUID = UUID(), date: Date, title: String, placeName: String, moodSymbol: String, content: String) {
        self.id = id
        self.date = date
        self.title = title
        self.placeName = placeName
        self.moodSymbol = moodSymbol
        self.content = content
    }
}

struct WeatherAlert {
    enum Severity {
        case info, warning, severe
    }
    var severity: Severity
    var message: String
    var systemImage: String

    var tintColor: Color {
        switch severity {
        case .info: Color(red: 0.08, green: 0.45, blue: 0.54)
        case .warning: Color(red: 0.78, green: 0.57, blue: 0.10)
        case .severe: Color(red: 0.78, green: 0.17, blue: 0.17)
        }
    }
}

extension ItineraryDay {
    var weatherAlert: WeatherAlert? {
        let w = weather.lowercased()
        if w.contains("大雨") || w.contains("暴雨") || w.contains("台风") {
            return WeatherAlert(severity: .severe, message: "强降雨天气，建议调整户外行程，携带雨具", systemImage: "cloud.bolt.rain.fill")
        } else if w.contains("雨") {
            return WeatherAlert(severity: .warning, message: "有降雨，记得携带雨伞", systemImage: "cloud.rain.fill")
        } else if w.contains("雪") {
            return WeatherAlert(severity: .warning, message: "有降雪，注意保暖及路面湿滑", systemImage: "cloud.snow.fill")
        } else if w.contains("雾") || w.contains("霾") {
            return WeatherAlert(severity: .warning, message: "能见度较低，出行注意路况", systemImage: "cloud.fog.fill")
        } else if w.contains("大风") || w.contains("强风") {
            return WeatherAlert(severity: .warning, message: "风力较强，户外活动注意安全", systemImage: "wind")
        }
        return nil
    }
}

struct TripThemeRoute: Identifiable, Hashable {
    let id: UUID
    var name: String
    var tagline: String
    var systemImage: String
    var tint: Color
    var placeIDs: [DestinationPlace.ID]

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: TripThemeRoute, rhs: TripThemeRoute) -> Bool {
        lhs.id == rhs.id
    }
}

enum TicketType: String, CaseIterable, Identifiable {
    case flight = "机票"
    case train = "火车票"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .flight:
            return "airplane"
        case .train:
            return "train.side.front.car"
        }
    }
}

struct TransportTicket: Identifiable, Hashable {
    let id: UUID
    var type: TicketType
    var number: String
    var provider: String
    var origin: String
    var destination: String
    var departureDate: Date
    var departureTime: String
    var arrivalTime: String
    var duration: String
    var price: Int
    var seatInfo: String
    var remainingCount: Int
}
