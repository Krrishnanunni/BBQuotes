//
//  ContentView.swift
//  BBQuotes
//
//  Created by Krishnanunni K A on 21/11/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
            TabView{
                Tab("Breaking Bad",systemImage: "tortoise"){
                    QuoteView(show: "Breaking Bad")
//                        .toolbarVisibility(.visible, for: .tabBar)
                }
                Tab("Better Call Saul",systemImage: "briefcase"){
                    QuoteView(show: "Better Call Saul")
//                        .toolbarVisibility(.visible, for: .tabBar)
                }
            }
            .preferredColorScheme(.dark)
        }
    
}

#Preview {
    ContentView()
}
