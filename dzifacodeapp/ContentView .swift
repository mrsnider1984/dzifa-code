import SwiftUI

//- [ ] Image of Person
//- [ ] Image in a circle
//- [ ] Border around the image
//- [ ] text view that says anxiety
//- [ ] Background color
//- [ ] Show more details button
//add the updated profile to Richards page

struct ContentView: View {
    @State private var showDetails = false
    @State private var selectedColor: Color = Color("tone1")
    @State private var selectedHairColor: Color = Color("hair1")
    
    let skinToneColors = ["tone1", "tone2", "tone3", "tone4", "tone5", "tone6", "tone7", "tone8"]
    let hairColors = ["hair1", "hair2", "hair3", "hair4", "hair5", "hair6", "hair7", "hair8"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color("teal1").ignoresSafeArea()
                
                VStack(alignment: .center, spacing: 20) {
                    // Title
                    Text("Be Dzifia..")
                        .bold()
                        .font(.largeTitle)
                        .foregroundStyle(Color("navy1"))
                    
                    // Profile + Hair Image Stack
                    ZStack {
                        // Background Circle
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color("teal1"), Color("teal2")]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 200, height: 200)
                        
                        // Profile Image with Skin Tone
                        Image("profile 1")
                            .resizable()
                            .scaledToFit()
                            .clipShape(Circle())
                            .frame(width: 200, height: 200)
                            .overlay(
                                Circle().stroke(Color("navy1"), lineWidth: 5)
                            )
                            .colorMultiply(selectedColor)
                        
                        // Hair Image (white base, color-tinted)
                        Image("hairStyle1")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100) // Slightly smaller for neat fit
                            .offset(y: -30) // Move slightly up to align at top inside profile
                            .colorMultiply(selectedHairColor)
                            .allowsHitTesting(false)
                            .opacity(1.0)
                    }
                    
                    // Skin Tone Button
                    Button(action: {
                        showDetails = true
                    }, label: {
                        Text("Skin Tone & Shirt")
                            .bold()
                            .foregroundStyle(Color("navy1"))
                            .font(.title2)
                    })
                    .sheet(isPresented: $showDetails) {
                        DetailsPage()
                    }
                    
                    // Skin Tone Color Grid
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 15) {
                        ForEach(skinToneColors, id: \.self) { colorName in
                            Circle()
                                .fill(Color(colorName))
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Circle().stroke(Color("orange1"), lineWidth: 4)
                                )
                                .onTapGesture {
                                    selectedColor = Color(colorName)
                                }
                        }
                    }
                    
                    // Hair Color Label
                    Text("Hair & Eyes")
                        .bold()
                        .font(.title2)
                        .foregroundStyle(Color("navy1"))
                        .padding(.top)
                    
                    // Hair Color Buttons Grid
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 15) {
                        ForEach(hairColors, id: \.self) { colorName in
                            Circle()
                                .fill(Color(colorName))
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Circle().stroke(Color("orange1"), lineWidth: 4)
                                )
                                .onTapGesture {
                                    selectedHairColor = Color(colorName)
                                }
                        }
                    }
                    
                    // Continue Button
                    NavigationLink(destination: SimpleMachines()) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 100)
                                .fill(Color("orange1"))
                                .frame(width: 300, height: 50)
                            Text("Continue")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(Color("navy1"))
                        }
                        .padding(.top, 20)
                        
                    }
                    
                    
                    Spacer()
                }
                .padding(.top, 50)
            }
        }
    }
    
}
