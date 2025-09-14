//
//  SUIFieldModel.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 05/11/24.
//

import Foundation
import SwiftUI

enum SUIFieldModelType {
    case global
}

enum SUIFieldModelWidgetType {
    case text
    case hstack
    case vstack
    case invalid
}

typealias FieldModel = any SUIFieldModel


protocol SUIFieldModel: ObservableObject, Identifiable {
    var id: Int { get }
    var title: String? { get set}
    var subItems: [FieldModel] { get set}
}

extension SUIFieldModel {
    var id: Int {
        return UUID().hashValue
    }
    
    var title: String? {
        return nil
    }
    
    var subItems: [FieldModel]? {
        return nil
    }
}

class SUIDisplayModelBase: SUIFieldModel, Identifiable, ObservableObject, Hashable {
    
    @Published var title: String?
    @Published var subItems: [FieldModel] = []
    var wigdetType: SUIFieldModelWidgetType = .invalid
    var modelType: SUIFieldModelType = .global
    
    convenience init(widgetType: SUIFieldModelWidgetType) {
        self.init()
        self.wigdetType = widgetType
    }
    
    static func == (lhs: SUIDisplayModelBase, rhs: SUIDisplayModelBase) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
