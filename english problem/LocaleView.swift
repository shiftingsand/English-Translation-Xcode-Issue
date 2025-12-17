//
//  LocaleView.swift
//  english problem
//
//  Created by Chris Wu on 12/17/25.
//

import SwiftUI

struct LocaleView : View {
    let oneLocale : LocaleInfo
    
    var body: some View {
        let oldWay : String = String(
            localized: "old.way",
            defaultValue: "en Color Old Way"
        )
        
        GridRow {
            Text("In Use:")
            Text(oneLocale.identifier)
        }
        .font(.title)
        
        Text("Untouched").bold().underline()
            .padding(.top)
        
        Text(oldWay)
        Text(.newWay)
            .foregroundStyle(Color.red)
        
        HStack {
            Text("Specify Locale")
            Text(oneLocale.identifier)
        }
        .bold().underline()
        .padding(.top)
        
        Text(oldWay)
            .environment(\.locale, oneLocale.localeToUse)
        Text(.newWay)
            .environment(\.locale, oneLocale.localeToUse)
        
        Divider()
    }
}

#Preview {
    LocaleView(oneLocale: .canada)
}
