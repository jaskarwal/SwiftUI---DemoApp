//
//  CountryDetailView.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 08/08/23.
//

import SwiftUI

struct CountryDetailView: View {
    let countryName: String
    var body: some View {
        Text(countryName)
            .navigationTitle(countryName)
            .navigationBarTitleDisplayMode(.inline)
    }
}

struct CountryDetailView_Previews: PreviewProvider {
    static var previews: some View {
        CountryDetailView(countryName: "Country")
    }
}
