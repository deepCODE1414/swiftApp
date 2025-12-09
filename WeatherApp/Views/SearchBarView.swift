//
//  SearchBarView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct SearchBarView: View {
    @State private var searchText = ""

    var body: some View {
        HStack {
            TextField("Search for products", text: $searchText)
                .padding(10)
                .padding(.leading, 30)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .overlay(
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                            .padding(.leading, 8)
                        Spacer()
                    }
                )
        }
        .padding(.horizontal)
    }
}
