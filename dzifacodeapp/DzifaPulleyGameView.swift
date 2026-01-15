import SwiftUI

struct DzifaPulleyGameView: View {
    @State private var pullValue: Double = 0
    @State private var lifted: Bool = false
    
    var body: some View {
        ZStack {
            Color("Color 2").ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header
                Text("Dzifa Builds Africa")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("Color"))

                Text("Level 1: Water from the Well")
                    .foregroundColor(Color("Color"))

                Text("Use the pulley to lift the jerrycan!")
                    .font(.subheadline)
                    .foregroundColor(Color("Color"))
                
                ZStack {
                    // Pulley frame
                    Rectangle()
                        .fill(Color("Color"))
                        .frame(width: 40, height: 180)
                        .offset(x: 0, y: -30)
                    
                    Rectangle()
                        .fill(Color("Color"))
                        .frame(width: 130, height: 20)
                        .offset(y: -110)
                    
                    Circle()
                        .fill(Color("Color"))
                        .frame(width: 40, height: 40)
                        .offset(y: -100)
                    
                    // Rope
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: -125))
                        path.addLine(to: CGPoint(x: 0, y: lifted ? -100 : 0))
                    }
                    .stroke(Color("Color"), lineWidth: 3)

                    // Jerrycan
                    Rectangle()
                        .fill(Color("Color 1"))
                        .frame(width: 60, height: 60)
                        .overlay(Text("💧"))
                        .offset(y: lifted ? -100 : 0)
                }
                .frame(height: 200)

                // Slider
                VStack {
                    Text("Pull Strength (N)")
                        .foregroundColor(Color("Color"))
                    Slider(value: $pullValue, in: 0...100)
                        .accentColor(Color("Color 1 "))
                        .padding()
                }

                // Button
                Button(action: {
                    lifted = pullValue >= 50
                }) {
                    Text("Pull the Rope")
                        .fontWeight(.bold)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("Color 1"))
                        .foregroundColor(Color("Color"))
                        .cornerRadius(10)
                }
                .padding(.horizontal)

                // Result
                if lifted {
                    Text("✅ Dzifa lifted it with ease!")
                        .padding()
                        .background(Color("Color 2"))
                        .cornerRadius(8)
                        .foregroundColor(Color("Color"))
                }

                // Beads
                HStack(spacing: 20) {
                    ForEach(0..<5) { _ in
                        Circle()
                            .fill(Color("Color 1"))
                            .frame(width: 24, height: 24)
                            .overlay(Circle().stroke(Color("Color"), lineWidth: 1))
                    }
                }

                Spacer()
            }
            .padding()
        }
    }
}


    


struct DzifaPulleyGameView_Previews: PreviewProvider {
    static var previews: some View {
        DzifaPulleyGameView()
    }
}

