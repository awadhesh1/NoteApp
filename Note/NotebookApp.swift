import SwiftUI

//@main
//struct NotebookApp: App {
//    @StateObject private var store = NoteStore()
//
//    var body: some Scene {
//        WindowGroup {
//            NotesListView()
//                .environmentObject(store)
//        }
//    }
//}
 
@main
struct NotebookApp: App {
   // @StateObject private var store = NoteStore()

    var body: some Scene {
        WindowGroup {
             
            ContentView()
              //  .environmentObject(store)
        }
    }
}
 

