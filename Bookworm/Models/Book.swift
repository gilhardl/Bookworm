//
//  Book.swift
//  Bookworm
//
//  Created by Lucas GILHARD on 09/09/2025.
//

import Foundation
import SwiftData

@Model
class Book {
    static var genres: [Genre] = [.Fantasy, .Horror, .Kids, .Mystery, .Poetry, .Romance, .Thriller]

    var title: String
    var author: String
    var genre: Genre
    var review: String
    var rating: Int

    init(
        title: String,
        author: String,
        genre: Genre,
        review: String,
        rating: Int
    ) {
        self.title = title
        self.author = author
        self.genre = genre
        self.review = review
        self.rating = rating
    }
    
    enum Genre: String, Codable {
        case Fantasy = "Fantasy"
        case Horror = "Horror"
        case Kids = "Kids"
        case Mystery = "Mystery"
        case Poetry = "Poetry"
        case Romance = "Romance"
        case Thriller = "Thriller"
    }
}
