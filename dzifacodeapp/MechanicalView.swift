//
//  MechanicalView.swift
//  dzifacodeapp
//
//  Created by richard snider on 4/29/25.
//

import SwiftUI

struct MechanicalView: View {
    @State private var weight: Double = 35
    @State private var number: Double = 5
    @State private var result: Double? = nil
    var body: some View {
        NavigationStack {
            ZStack {
                Color("Color 2")
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    HStack {
                        NavigationLink(destination: SimpleMachines()) {
                            Image(systemName:"arrowshape.backward.circle")
                                .padding()
                                .font(.system(size: 30))
                                .tint(Color.color)

                        }
                        

                        Spacer()
                            
                    }
                    Spacer()
                    HStack {
                        NavigationLink(destination: ElectricalView()) {
                            Text("Electrical")
                                .tint(Color.color)
                        }
                        
                        Text("Mechanical")
                            .padding(8)
                            .background(Color.color)
                            .cornerRadius(10)
                            .foregroundStyle(.color1)
                    }
                    
                    
                    VStack(spacing: 10) {
                        HStack {
                            Text("W")
                            TextField("Weight", value: $weight, formatter: NumberFormatter())
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 80)
                        }
                        HStack {
                            Text("N")
                            TextField("Number", value: $number, formatter: NumberFormatter())
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 80)
                        }
                    }
                    
                    Text("Fe = W / N")
                        .font(.headline)
                    
                    Button("Calculate") {
                        if number != 0 {
                            result = weight / number
                        } else {
                            result = nil
                        }
                    }
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(10)
                    .foregroundColor(.black)
                    
                    if let result = result {
                        Text("\(String(format: "%.1f", result)) Required Force")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.orange)
                    }
                    Spacer()
                }
            }
        } .navigationBarBackButtonHidden(true)
        
    }
}

#Preview {
    MechanicalView()
}
