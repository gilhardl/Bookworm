//
//  RatingEmoji.swift
//  Bookworm
//
//  Created by Lucas GILHARD on 09/09/2025.
//

import SwiftUI

struct RatingEmoji: View {
    var rating: Int

    var emoji: String {
        switch rating {

        case 1:
            return "🙁"
        case 2:
            return "😕"
        case 3:
            return "🙂"
        case 4:
            return "😀"
        case 5:
            return "🤯"
        default:
            return "😭"
        }
    }

    var body: some View {
        Text(emoji)
    }
}

#Preview {
    RatingEmoji(rating: 3)
}
