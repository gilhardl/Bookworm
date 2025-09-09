//
//  ContentView.swift
//  Bookworm
//
//  Created by Lucas GILHARD on 09/09/2025.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            BooksView()
        }
    }
}

#Preview {
    ContentView()
}
