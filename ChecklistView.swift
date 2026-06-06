import SwiftUI

struct ChecklistView: View {
    @EnvironmentObject private var store: TravelStore

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("出发准备")
                                .font(.headline)

                            Spacer()

                            Text("\(Int(store.packingProgress * 100))%")
                                .font(.headline.monospacedDigit())
                                .foregroundStyle(Color(red: 0.08, green: 0.45, blue: 0.54))
                        }

                        ProgressView(value: store.packingProgress)
                            .tint(Color(red: 0.08, green: 0.45, blue: 0.54))

                        Text("先把证件、电子设备和天气相关物品确认好，临出发会轻松很多。")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 6)
                }

                Section("打包清单") {
                    ForEach(store.packingItems) { item in
                        Toggle(isOn: Binding(
                            get: { item.isPacked },
                            set: { newValue in
                                store.setPackingItemPacked(itemID: item.id, isPacked: newValue)
                            }
                        )) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.title)
                                    .font(.body)

                                Text(item.category)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("清单")
        }
    }
}
