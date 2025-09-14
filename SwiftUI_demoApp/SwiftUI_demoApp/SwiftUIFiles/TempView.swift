//
//  TempView.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 05/11/24.
//

import SwiftUI

struct TempView: View {
    @Environment(\.theme) private var theme
    @ObservedObject var viewModel: TempViewModel
    
    var body: some View {
        theme.widget(from: viewModel.fields.tempView.modelType, viewModel.fields.tempView.wigdetType, model: viewModel.fields.tempView)
    }
}

#Preview {
    TempView(viewModel: TempViewModel())
}
