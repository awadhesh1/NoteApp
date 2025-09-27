 
import SwiftUI

struct NotesListView: View {
    @EnvironmentObject var store: NoteStore
    @State private var selectedNote: Note?

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.filteredNotes) { note in
                    NavigationLink(destination: NoteEditorView(note: note)) {
                        NoteRow(note: note)
                    }
                }
                .onDelete { offsets in
                    store.delete(at: offsets, in: store.filteredNotes)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Notebook")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        let note = store.addNote()
                        selectedNote = note
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .onChange(of: store.notes) { _ in
                if let selectedNote, !store.notes.contains(where: { $0.id == selectedNote.id }) {
                    self.selectedNote = nil
                }
            }
        }
        .searchable(text: $store.query)
    }
}

private struct NoteRow: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(note.title.isEmpty ? "Untitled" : note.title)
                .font(.headline)
            Text(note.body)
                .lineLimit(2)
                .foregroundStyle(.secondary)
                .font(.subheadline)
        }
    }
}

#Preview("NotesListView") {
    let store = NoteStore()
    let n1 = store.addNote()
    store.update(n1, title: "Groceries", body: "Eggs\nMilk\nBread")
    let n2 = store.addNote()
    store.update(n2, title: "Ideas", body: "Notebook app tweaks and features")
    return NotesListView()
        .environmentObject(store)
}

#Preview("NoteRow") {
    let sample = Note(title: "Sample", body: "This is a sample note body to preview wrapping.", updatedAt: Date())
    return NoteRow(note: sample)
        .padding()
        .previewLayout(.sizeThatFits)
}
 
