//
//  CharacterView.swift
//  BBQuotes
//
//  Created by Krishnanunni K A on 21/12/26.
//

import SwiftUI

struct CharacterView: View {
    var character:Char
    var show:String
    var body: some View {
        GeometryReader{ geo in
            ZStack(alignment: .top){
                Image(show.lowercased().replacingOccurrences(of: " ", with: ""))
                    .resizable()
                    .scaledToFit()

                ScrollView{
                    AsyncImage(url: character.images[0]) { Image in
                        Image
                            .resizable()
                            .scaledToFill()
                        
                        
                    } placeholder: {
                        ProgressView()
                    }.frame(width: geo.size.width / 1.2, height: geo.size.height / 1.8)
                        .clipShape(.rect(cornerRadius: 25))
                        .padding(.top,60)
                    
                    VStack(alignment: .leading){
                        Text(character.name)
                            .font(.largeTitle)
                        
                        Text("Potrayed by: \(character.portrayedBy)")
                            .font(.subheadline)
                        Divider()
                        Text("\(character.name) Character Info")
                            .font(.title2)
                        
                        Text("Born : \(character.birthday)")
                        Divider()
                        Text("Occupations")
                            
                        ForEach(character.occupations , id: \.self){ occupation in
                            Text("•\(occupation)")
                                .font(.subheadline)
                            
                        }
                        Divider()
                        Text("Nicknames")
                        if character.aliases.count > 0 {
                            ForEach(character.aliases, id: \.self) { nicknames in
                                Text("•\(nicknames)")
                            }
                                
                        }
                        
                    }.frame(width: geo.size.width / 1.25, alignment: .leading)
                    
                }
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    CharacterView(character: ViewModel().character, show: "Breaking Bad")
}
