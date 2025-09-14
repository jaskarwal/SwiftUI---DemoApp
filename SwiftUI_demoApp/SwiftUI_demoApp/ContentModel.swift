//
//  ContentModel.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 08/08/23.
//

import Foundation

// MARK: - Welcome
struct CountryList: Codable {
    let status: String
    let statusCode: Int
    let version, access: String
    let data: [String: Datum]

    enum CodingKeys: String, CodingKey {
        case status
        case statusCode = "status-code"
        case version, access, data
    }
}

// MARK: - Datum
struct Datum: Codable {
    let country: String
    let region: Region
}

enum Region: String, Codable {
    case africa = "Africa"
    case antarctic = "Antarctic"
    case asia = "Asia"
    case centralAmerica = "Central America"
}
