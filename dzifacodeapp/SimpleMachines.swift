//
//  SimpleMachines.swift
//  SheRises
//
//  Created by robin mifsud on 4/22/25.
//

import SwiftUI

struct SimpleMachines: View {
    
    var body: some View {
        
        // questions -  add links to other pages
        
        NavigationStack{
            ZStack{
                Color("Color 2")
                    .edgesIgnoringSafeArea(.all)
                
                
                VStack{
                    
                    Text("Obuasi Ghana Discovers")
                        .font(.title)
                        .padding(.top, 50)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("Color"))
                    
                    Text("Simple Machines")
                        .font(.title)
                        .padding(.top, 0)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("Color"))
                    
                    Text("Click image to watch video")
                        .font(.footnote)
                        .padding(.top, 0)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("Color"))
                    
                    
                    HStack{
                        
                        NavigationLink(destination: {
                            WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=LiBcur1aqcg&list=PLBF97901B28094ABB"))
                        }, label: {
                            Image(.pulley)
                        })
                        
                        NavigationLink(destination: {
                            WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=igrMlzHL-qg&list=PLBF97901B28094ABB&index=4"))
                        }, label: {
                            Image(.plane)
                        })
                        
                    }
                    HStack{
                        
                        NavigationLink(destination: {
                            WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=TAJT2usN-g8&list=PLBF97901B28094ABB&index=6"))
                        }, label: {
                            Image(.wedge)
                        })
                        NavigationLink(destination: {
                            WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=ndT35aqDfAQ&list=PLBF97901B28094ABB&index=2"))
                        }, label: {
                            Image(.wheel)
                        })
                    }
                    HStack{
                        NavigationLink(destination: {
                            WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=4oPPQpF7bHY&list=PLBF97901B28094ABB&index=5"))
                        }, label: {
                            
                            
                            
                            Image(.screw5)
                            
                            
                        })
                        NavigationLink(destination: {
                            WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=E8RA9Kw_IaE&list=PLBF97901B28094ABB&index=3"))
                            WebView(webViewModel: WebViewModel(url:
                                                                
                                                                "https://www.youtube.com/watch?v=fzljPiPy9nw                            "))
                        }, label: {
                            
                            Image(.level)
                            
                        })
                        
                        
                    }
                    
                    NavigationLink(destination: DzifaPulleyGameView()) {
                        ZStack{
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                                .frame(width: 300, height: 80)
                            HStack{
                                Text("Continue")
                                    .font(.system(size: 30, weight: .bold, design: .default))
                                    .foregroundStyle (Color("Color"))
                                    .padding()
                                Image(.controller)
                            }
                        }
                    }
                    // Continue button
//                    ZStack{
//                        RoundedRectangle(cornerRadius: 20)
//                            .fill(Color.white)
//                            .frame(width: 300, height: 80)
//                        HStack{
//                            Text("Continue")
//                                .font(.system(size: 30, weight: .bold, design: .default))
//                                .foregroundStyle (Color("Color"))
//                                .padding()
//                            Image(.controller)
//                        }
//                    }
                    // 3 bottom buttons
                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 50)
                                .fill(Color.white)
                                .frame(width: 120, height: 50)
                            
                            
                            NavigationLink(destination: {
                                WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=gWKOjncBMCQ"))
                                WebView(webViewModel: WebViewModel(url: "https://www.youtube.com/watch?v=jtk2V0M6k3M"))
                                
                                
                                
                                //
                            }, label: {
                                Image(.play1)
                                
                            })
                            
                            
                        }
                        NavigationLink(destination: QuizPage()) {
                            ZStack {
                     
                                RoundedRectangle(cornerRadius: 50)
                                    .fill(Color.white)
                                    .frame(width: 120, height: 50)
                                Text ("?")
                                    .font(.system(size:35))
                                    .fontWeight(.bold)
                            }
                        
                        }
                       
                        NavigationLink(destination: ElectricalView()) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 50)
                                    .fill(Color.white)
                                    .frame(width: 120, height: 50)
                                
                                Image(.sym3)
                            }
                        }
//                        ZStack {
//                            RoundedRectangle(cornerRadius: 50)
//                                .fill(Color.white)
//                                .frame(width: 120, height: 50)
//                            
//                            Image(.sym3)
//                        }
                    }
                }
            }
            
        } .navigationBarBackButtonHidden(true)
    }
    
    
}





#Preview {
    SimpleMachines()
}
