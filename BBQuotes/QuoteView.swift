//
//  QuoteView.swift
//  BBQuotes
//
//  Created by Krishnanunni K A on 21/11/26.
//

import SwiftUI

struct QuoteView: View {
    let vm = ViewModel()
    let show:String
    var body: some View {
        
            TabView{
                Tab("Breaking Bad",systemImage: "tortoise"){
                    Text("Breaking Bad View")
//                        .toolbarVisibility(.visible, for: .tabBar)
                }
                Tab("Better Call Saul",systemImage: "briefcase"){
                    Text("Better Call Saul View")
//                        .toolbarVisibility(.visible, for: .tabBar)
                }
            }
            .preferredColorScheme(.dark)
        }
    
}

#Preview {
    QuoteView(show: "Breaking Bad")
}
