import Foundation
import Combine

final class NoteStore: ObservableObject {
    @Published private(set) var notes: [Note] = []
    @Published var query: String = ""

    private let fileURL: URL
    private var saveCancellable: AnyCancellable?

    init(filename: String = "notes.json") {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.fileURL = documents.appendingPathComponent(filename)

        load()

        // Autosave with debounce to avoid writing on every keystroke
        saveCancellable = $notes
            .debounce(for: .milliseconds(400), scheduler: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.save()
            }
    }

    var filteredNotes: [Note] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return notes.sorted { $0.updatedAt > $1.updatedAt } }
        return notes.filter {
            $0.title.lowercased().contains(q) || $0.body.lowercased().contains(q)
        }
        .sorted { $0.updatedAt > $1.updatedAt }
    }

    func addNote() -> Note {
        let new = Note(title: "Untitled", body: "")
        notes.insert(new, at: 0)
        return new
    }

    func update(_ note: Note, title: String, body: String) {
        guard let idx = notes.firstIndex(where: { $0.id == note.id }) else { return }
        var updated = notes[idx]
        updated.title = title
        updated.body = body
        updated.updatedAt = Date()
        notes[idx] = updated
    }

    func delete(at offsets: IndexSet, in list: [Note]) {
        // Map offsets from filtered list to main notes array
        let idsToDelete = offsets.map { list[$0].id }
        notes.removeAll { idsToDelete.contains($0.id) }
    }

    private func load() {
        do {
            let data = try Data(contentsOf: fileURL)
            let decoded = try JSONDecoder().decode([Note].self, from: data)
            self.notes = decoded
        } catch {
            self.notes = []
        }
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(notes)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
            // In a production app, handle errors (log/surface)
        }
    }
}
