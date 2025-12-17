//
//  LocaleInfo.swift
//  english problem
//
//  Created by Chris Wu on 12/17/25.
//

import SwiftUI

enum LocaleInfo : String, Identifiable, CaseIterable, Hashable {
    case canada
    case unitedStates
    case germany
    case australia
    
    static var whichLocalesToUse : [LocaleInfo] {
        return [.canada]
    }
    
    var identifier : String {
        switch self {
            case .canada:
                "en-CA"
            case .australia:
                "en-AU"
            case .unitedStates:
                "en"
            case .germany:
               "de"
        }
    }
    
    var localeToUse : Locale {
        Locale(identifier: self.identifier)
    }
    
    var id: String { self.rawValue }
}
