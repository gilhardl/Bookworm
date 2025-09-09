//
//  BooksView.swift
//  Bookworm
//
//  Created by Lucas GILHARD on 09/09/2025.
//

import SwiftData
import SwiftUI

struct BooksView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [
        SortDescriptor(\Book.title),
        SortDescriptor(\Book.author),
    ])
    private var books: [Book]

    @State private var showingAddBookSheet = false

    var body: some View {
        List {
            ForEach(books) { book in
                NavigationLink(value: book) {
                    HStack {
                        RatingEmoji(rating: book.rating)
                        VStack {
                            Text(book.title)
                                .font(.headline)
                            Text(book.author)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .onDelete(perform: deleteBook)
        }
        .navigationTitle("Bookworm")
        .navigationDestination(for: Book.self) {
            BookView(book: $0)
        }
        .toolbar(content: {
            ToolbarItem(placement: .topBarLeading) {
                EditButton()
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button("Add new book", systemImage: "plus") {
                    showingAddBookSheet.toggle()
                }
            }
        })
        .sheet(isPresented: $showingAddBookSheet) {
            AddBookView()
        }
    }
    
    private func deleteBook(at offsets: IndexSet) -> Void {
        for index in offsets {
            let book = books[index]
            modelContext.delete(book)
        }
    }
}

#Preview {
    BooksView()
        .modelContainer(for: Book.self, inMemory: true)
}
