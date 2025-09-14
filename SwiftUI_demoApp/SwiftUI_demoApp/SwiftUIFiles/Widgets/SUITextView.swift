//
//  SUITextView.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 05/11/24.
//

import SwiftUI

struct SUITextView: View {
    @Environment(\.theme) private var theme
    @ObservedObject var model: SUIDisplayModelBase
    var body: some View {
        Text(model.title ?? "")
    }
}

#Preview {
    SUITextView(model: SUIDisplayModelBase())
}
