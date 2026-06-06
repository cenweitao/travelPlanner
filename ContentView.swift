import SwiftUI

enum AppPalette {
    static let primary = Color(red: 0.09, green: 0.49, blue: 0.58)
    static let lagoon = Color(red: 0.16, green: 0.63, blue: 0.61)
    static let coral = Color(red: 0.92, green: 0.47, blue: 0.34)
    static let gold = Color(red: 0.90, green: 0.72, blue: 0.39)
    static let ink = Color(red: 0.13, green: 0.21, blue: 0.28)
    static let mist = Color(red: 0.93, green: 0.97, blue: 0.98)
}

struct BrandMark: View {
    var size: CGFloat = 56

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [AppPalette.primary, AppPalette.lagoon, AppPalette.coral],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Circle()
                .fill(
                    RadialGradient(
                        colors: [AppPalette.gold.opacity(0.95), .clear],
                        center: .topLeading,
                        startRadius: 6,
                        endRadius: size * 0.52
                    )
                )
                .padding(size * 0.08)

            Image(systemName: "airplane.departure")
                .font(.system(size: size * 0.34, weight: .bold))
                .foregroundStyle(.white)

            Image(systemName: "sparkles")
                .font(.system(size: size * 0.16, weight: .bold))
                .foregroundStyle(.white.opacity(0.92))
                .offset(x: size * 0.24, y: -size * 0.24)
        }
        .frame(width: size, height: size)
        .shadow(color: AppPalette.primary.opacity(0.22), radius: 14, y: 6)
    }
}

struct ContentView: View {
    @EnvironmentObject private var store: TravelStore

    var body: some View {
        TabView {
            DiscoverView()
                .tabItem {
                    Label("探索", systemImage: "sparkle.magnifyingglass")
                }

            ItineraryView()
                .tabItem {
                    Label("行程", systemImage: "calendar")
                }

            MapScreen()
                .tabItem {
                    Label("地图", systemImage: "map")
                }

            ChecklistView()
                .tabItem {
                    Label("清单", systemImage: "checklist")
                }

            JournalView()
                .tabItem {
                    Label("日记", systemImage: "book.pages")
                }

            ProfileView()
                .tabItem {
                    Label("我的", systemImage: "person.crop.circle")
                }
        }
        .tint(AppPalette.primary)
        .task {
            await store.loadBootstrapIfNeeded()
        }
        .alert("服务连接异常", isPresented: Binding(
            get: { store.apiErrorMessage != nil },
            set: { showing in
                if !showing {
                    store.apiErrorMessage = nil
                }
            }
        )) {
            Button("确定", role: .cancel) {
                store.apiErrorMessage = nil
            }
        } message: {
            Text(store.apiErrorMessage ?? "")
        }
    }
}
