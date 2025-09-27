import SwiftUI

struct NoteEditorView: View {
    @EnvironmentObject var store: NoteStore

    let note: Note
    @State private var titleText: String
    @State private var bodyText: String

    init(note: Note) {
        self.note = note
        _titleText = State(initialValue: note.title)
        _bodyText = State(initialValue: note.body)
    }

    var body: some View {
        VStack(spacing: 0) {
            TextField("Title", text: $titleText)
                .font(.title2.weight(.semibold))
                .padding()
                .background(Color(.systemBackground))

            Divider()

            TextEditor(text: $bodyText)
                .padding(.horizontal)
                .scrollContentBackground(.hidden)
        }
        .navigationTitle("Edit Note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    save()
                }
                .bold()
            }
        }
        .onDisappear(perform: save)
    }

    private func save() {
        store.update(note, title: titleText, body: bodyText)
    }
}
#Preview("NoteRow") {
    let sample = Note(title: "Sample", body: "This is a sample note body to preview wrapping.", updatedAt: Date())
    return NoteEditorView(note: sample)
        .padding()
        .previewLayout(.sizeThatFits)
}
