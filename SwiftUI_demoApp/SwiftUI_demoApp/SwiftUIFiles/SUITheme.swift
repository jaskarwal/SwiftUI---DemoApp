//
//  SUITheme.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 05/11/24.
//

import Foundation
import SwiftUI

protocol SUIThemeComponents {
    var globalComponents: SUIGlobalComponent { get }
}

struct SUIGlobalComponent {
    
    @ViewBuilder func widget(_ type: SUIFieldModelWidgetType, model: SUIDisplayModelBase) -> some View {
        switch type {
        case .hstack:
            SUIHstackView(model: model)
        case .invalid:
            Text("hello")
        case .text:
            SUITextView(model: model)
        case .vstack:
            Text("hello")
        }
    }
}

struct SUITheme: SUIThemeComponents {
    var globalComponents: SUIGlobalComponent = SUIGlobalComponent()
    
    @ViewBuilder func widget(from element: SUIFieldModelType,_ type: SUIFieldModelWidgetType, model: SUIDisplayModelBase) -> some View {
        
        switch element {
        case .global:
            globalComponents.widget(type, model: model)
        }
    }
}

extension SUITheme {
    static let `default` = SUITheme()
}

struct ThemeEnvironmentKey: EnvironmentKey {
    static var defaultValue = SUITheme.default
}

extension EnvironmentValues {
    var theme: SUITheme {
        get { self[ThemeEnvironmentKey.self] }
        set { self[ThemeEnvironmentKey.self] = newValue}
    }
}
