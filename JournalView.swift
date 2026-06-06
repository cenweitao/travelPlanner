import SwiftUI

struct JournalView: View {
    @EnvironmentObject private var store: TravelStore
    @State private var showingComposer = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        showingComposer = true
                    } label: {
                        Label("记录今天的旅行片段", systemImage: "square.and.pencil")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, 8)
                    }
                }

                Section("旅行日记") {
                    ForEach(store.journalEntries) { entry in
                        JournalEntryRow(entry: entry)
                    }
                }
            }
            .navigationTitle("日记")
            .sheet(isPresented: $showingComposer) {
                JournalComposerView()
                    .environmentObject(store)
            }
        }
    }
}

private struct JournalEntryRow: View {
    var entry: JournalEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(entry.title)
                    .font(.headline)

                Spacer()

                Text(entry.moodSymbol)
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(Capsule().fill(Color(.tertiarySystemGroupedBackground)))
            }

            HStack(spacing: 8) {
                Label(entry.placeName, systemImage: "mappin.and.ellipse")
                Text(entry.date, style: .date)
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            Text(entry.content)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, 6)
    }
}

private struct JournalComposerView: View {
    @EnvironmentObject private var store: TravelStore
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var content = ""
    @State private var mood = "晴"

    private let moods = ["晴", "饱", "累", "美", "雨"]

    var body: some View {
        NavigationStack {
            Form {
                Section("标题") {
                    TextField("例如：在海边等日落", text: $title)
                }

                Section("心情") {
                    Picker("心情", selection: $mood) {
                        ForEach(moods, id: \.self) { mood in
                            Text(mood).tag(mood)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("内容") {
                    TextEditor(text: $content)
                        .frame(minHeight: 160)
                }
            }
            .navigationTitle("新日记")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        store.addJournalEntry(title: title, content: content, moodSymbol: mood)
                        dismiss()
                    }
                }
            }
        }
    }
}
