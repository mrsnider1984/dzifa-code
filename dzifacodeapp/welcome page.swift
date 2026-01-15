import SwiftUI

struct Welcomepage: View {
    var body: some View {
        NavigationStack{
            
            
            ZStack{
                Color(.color2)
                    .edgesIgnoringSafeArea(.all)
                VStack {
                    Image("DzifaLogo")
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius:80))
                        .frame(width:500,height:300)
                        .opacity(0.8)
                    
                    Text("Welcome!")
                        .font(.largeTitle)
                        .bold()
                    Text("Making STEM Fun")
                        .font(.headline)
                        .padding(.bottom,200)
                    
                    
                    NavigationLink(destination: ContentView()) {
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
                    
                    
                }
                
                //.padding()
            }
        }
    }
}
#Preview {
    Welcomepage()
}
