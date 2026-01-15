//
//  SwiftUIView.swift
//  Dzifia 1
//
//  Created by Lisa Harper on 4/23/25.
//

import SwiftUI

struct DetailsPage: View {
 @State   var showAnxiety = false
    var body: some View {
        ZStack{
            Color("orange1").ignoresSafeArea()
            
            VStack{
                Text("Hi I am Dzifia! I want to learn about everything engineering,past and future!")
                    .bold()
                    .font(.largeTitle)
                    .foregroundStyle(Color("navy1"))
                
                Toggle("Lock in Dzifia for Learning",
                       isOn: $showAnxiety).tint(
                        .blue)
                       .bold()
                       .font(.largeTitle)
                       .foregroundStyle(Color("navy1"))
                
                if showAnxiety {
                    Image ("hairStyle1")
                    
                }
            }
        }
    }
}

#Preview {
   DetailsPage()
}
