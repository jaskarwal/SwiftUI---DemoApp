//
//  SUIHstackView.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 05/11/24.
//

import SwiftUI

struct SUIHstackView: View {
    @Environment(\.theme) private var theme
    @ObservedObject var model: SUIDisplayModelBase
    var body: some View {
        if let values = model.subItems as? [SUIDisplayModelBase], !values.isEmpty {
            ForEach(values) { item in
                theme.widget(from: item.modelType, item.wigdetType, model: item)
            }
        }
    }
}

#Preview {
    SUIHstackView(model: SUIDisplayModelBase())
}
