//
//  BookView.swift
//  Bookworm
//
//  Created by Lucas GILHARD on 09/09/2025.
//

import SwiftData
import SwiftUI

struct BookView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var book: Book
    
    @State private var isConfirmingDelete = false
    
    var body: some View {
        ScrollView {
            ZStack(alignment: .bottomTrailing) {
                Image(book.genre.rawValue)
                    .resizable()
                    .scaledToFill()
                
                Text(book.genre.rawValue.uppercased())
                    .fontWeight(.black)
                    .padding(8)
                    .foregroundStyle(.white)
                    .background(.black.opacity(0.75))
                    .clipShape(.capsule)
                    .shadow(radius: 8)
                    .offset(x: -10, y: -10)
                    
            }
            
            Text(book.author)
                .font(.title)
                .foregroundStyle(.secondary)
            
            Text(book.review)
                .padding()
            
            RatingPicker(rating: .constant(book.rating))
                .font(.largeTitle )
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
        .scrollBounceBehavior(.basedOnSize )
        .alert("Delete book", isPresented: $isConfirmingDelete) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                deleteBook()
            }
        } message: {
            Text("Are you sure you want to delete this book ?")
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Delete this book", systemImage: "trash") {
                    isConfirmingDelete.toggle()
                }
            }
        }
    }
    
    func deleteBook() -> Void {
        modelContext.delete(book)
        dismiss()
    }
}

#Preview {
    let book = Book(
        title: "Harry Potter",
        author: "J.K. Rowling",
        genre: .Fantasy,
        review: "Really nice book ! I'll recomend !",
        rating: 5
    )

    BookView(
        book: book
    )
}
