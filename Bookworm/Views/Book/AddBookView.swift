//
//  AddBookView.swift
//  Bookworm
//
//  Created by Lucas GILHARD on 09/09/2025.
//

import SwiftUI

struct AddBookView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss

    @State private var title = ""
    @State private var author = ""
    @State private var genre = Book.Genre.Fantasy
    @State private var review = ""
    @State private var rating = 3

    var body: some View {
        Form {
            Section {
                TextField("Book title", text: $title)
                TextField("Author", text: $author)
                Picker("Genre", selection: $genre) {
                    ForEach(Book.genres, id: \.self) {
                        Text("\($0.rawValue)")
                    }
                }
            }

            Section("Write your review") {
                TextEditor(text: $review)
                RatingPicker(rating: $rating)
                    .buttonStyle(.plain)
            }

            Section {
                Button("Add book") {
                    let book = Book(
                        title: title,
                        author: author,
                        genre: genre,
                        review: review,
                        rating: rating
                    )

                    modelContext.insert(book)
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    AddBookView()
}
