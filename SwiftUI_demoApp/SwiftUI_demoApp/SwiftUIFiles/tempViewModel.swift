//
//  tempViewModel.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 05/11/24.
//

import Foundation
import Combine
import SwiftUI


class TempViewModel: NSObject, ObservableObject, Identifiable {
    
    struct TempDisplayModels {
        var tempView = SUIDisplayModelBase()
    }
    
    @Published var fields: TempDisplayModels = TempDisplayModels()
    
    
    override init() {
        super.init()
        
        fields.tempView.wigdetType = .hstack
        fields.tempView.modelType = .global
        
        let firstText = SUIDisplayModelBase(widgetType: .text)
        firstText.title = "Heyyyyy"
        
        let secondText = SUIDisplayModelBase(widgetType: .text)
        secondText.title = "Meeeet"
        
        fields.tempView.subItems.append(firstText)
        fields.tempView.subItems.append(secondText)
    }
}
