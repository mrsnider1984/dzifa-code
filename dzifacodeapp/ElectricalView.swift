import SwiftUI

struct ElectricalView: View {
//    var title:String
    @State private var current: Double = 10
    @State private var resistance: Double = 5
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
                    Text("SheRises:DzifaCode\nSTEM Measure")
                                            .font(.title)
                                            .fontWeight(.bold)
                                            .multilineTextAlignment(.center)
                                            .padding(.top)
                                        
                    HStack {
                        Text("Electrical")
                            .padding(8)
                            .background(Color.color)
                            .cornerRadius(10)
                            .foregroundStyle(.color1)
                        NavigationLink(destination: MechanicalView()) {
                            Text("Mechanical")
                                .tint(Color .color)
                        }
                        
                    }
                    
                    
                    VStack(spacing: 10) {
                        HStack {
                            Text("I")
                            TextField("current", value: $current,formatter: NumberFormatter())
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 80)
                        }
                        HStack {
                            Text("R")
                            TextField("Resistance", value: $resistance, formatter: NumberFormatter())
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .frame(width: 80)
                        }
                    }
                    
                    Text("V = I * R")
                        .font(.headline)
                    
                    Button("Calculate") {
                        if resistance != 0 {
                            result = current * resistance
                        } else {
                            result = nil
                        }
                    }
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(10)
                    .foregroundColor(.black)
                    
                    if let result = result {
                        Text("\(String(format: "%.1f", result)) Required Voltage")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.orange)
                    }
                    Image("niceme")
                                            .resizable()
                                            .frame(width: 100, height: 100)
                                            .foregroundColor(.black)
                                        
                                        Text("Knowledge Level")
                                            .font(.title3)
                                            .fontWeight(.bold)
                                            .padding(.top)
                                        
                                        ProgressView(value: 0.4)
                                            .progressViewStyle(LinearProgressViewStyle(tint: .orange))
                                            .padding(.horizontal)
                                        
                                        Text("You’re ahead of 2,348 girls across the globe.\nYour self progress is novice level, keep up the good work — you are 10 pts from the next level.")
                                            .multilineTextAlignment(.center)
                                            .font(.subheadline)
                                            .padding(.horizontal)
                                        //                }
                                            .padding()
                                        
                }
            }
        } .navigationBarBackButtonHidden(true)
    }
    
}

#Preview {
    ElectricalView()
}
