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
                            .aspectRatio(contentMode: .fit)
                            .clipShape(.rect(cornerRadius: 50))
                        
                        
                    } placeholder: {
                        ProgressView()
                    }.frame(width: geo.size.width / 1.3, height: geo.size.height / 1.8)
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
                                
                        }else{
                            Text("None")
                                .font(.subheadline)
                        }
                        Divider()
                        
                        DisclosureGroup {
                            
                            if character.status == "Dead"{
                                Text(character.status)
                                    .font(.title2)
                                    .foregroundStyle(.red)
                                    .frame(maxWidth: .infinity,alignment: .leading)
                            }else{
                                Text(character.status)
                                    .font(.title2)
                                    .frame(maxWidth: .infinity,alignment: .leading)
                            }
                            if let death = character.death {
                                AsyncImage(url: death.image) { Image in
                                    Image
                                        .resizable()
                                        .scaledToFit()
                                        .clipShape(.rect(cornerRadius: 15))
                                    
                                    
                                } placeholder: {
                                    ProgressView()
                                }
                                Text("How : \(death.details)")
                                    .padding(.bottom,7)
                                
                                Text("Last Words : \" \(death.lastWords) \" ")
                                    
                                
                            }
                                
                            
                        } label: {
                            Text("Spoiler Alert!")
                        }
                        .frame(maxWidth: .infinity,alignment: .leading)
                        .padding(.bottom,60)

                        
                        
                    }.frame(width: geo.size.width / 1.25, alignment: .leading)
                        
                    
                }
                .scrollIndicators(.hidden)
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    CharacterView(character: ViewModel().character, show: "Breaking Bad")
}
