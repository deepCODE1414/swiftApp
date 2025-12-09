//
//  CategoriesScrollView.swift
//  WeatherApp
//
//  Created by Dipshikha Singh on 08/07/25.
//

import SwiftUI

struct CategoriesScrollView: View {
    let categories = ["Makeup", "Skincare", "Haircare", "Bath&Body","Frangnance","Health&Wellness", "Gifting"]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 15) {
                ForEach(categories, id: \.self) { category in
                    Text(category)
                        .padding(.horizontal, 15)
                        .padding(.vertical, 8)
                        .background(Color.pink.opacity(0.2))
                        .foregroundColor(.pink)
                        .cornerRadius(20)
                        .font(.subheadline)
                }
            }
            .padding(.horizontal)
        }
    }
}
