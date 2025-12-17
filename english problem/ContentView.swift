//
//  ContentView.swift
//  english problem
//
//  Created by Chris Wu on 12/17/25.
//

import SwiftUI

// Recreating translation problem I found. Set your device to English(Canada) to see the red text not get translated with iPadOS26.2.
struct ContentView: View {
    var body: some View {
        Grid(alignment: .leading) {
            GridRow {
                Text("Preferred Lang:")
                Text(Bundle.main.preferredLocalizations.first ?? "error")
            }
            .font(.title)
            
            ForEach(LocaleInfo.whichLocalesToUse) { oneLocale in
                LocaleView(oneLocale: oneLocale)
            }
        }
        .padding(.leading)
    }
}



#Preview {
    ContentView()
}
