//
//  QuizPage.swift
//  dzifacodeapp
//
//  Created by richard snider on 4/30/25.
//

import SwiftUI

struct QuizPage: View {
    @State   var text = ""
    @State var answer2 = ""
    @State var answer3 = ""
    @State var showAlert = false
    @State var alertMessage = ""
    @State  var counter: Int = 0
    var body: some View {
        ZStack{
            Color(.color2)
                .edgesIgnoringSafeArea(.all)
            VStack{
                
                Text("Level 1: Test Your Knowledge")
                    .font(.system(size: 30, weight: .bold, design: .default))
                Image("quizpic")
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .frame(width: 500, height: 300)
                Text("What are the main components of a pulley?")
                    .font(.system(size: 20, design: .default))
                    .padding()
                ZStack{
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.color1)
                        .frame(width: 300, height: 50)
                    TextField("Type Here...", text: $text)
                        .frame(width: 300, height: 50)
                }
                ZStack{
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.color1)
                        .frame(width: 300, height: 50)
                    TextField("Type Here...", text: $answer2)
                        .frame(width: 300, height: 50)
                }
                ZStack{
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.color1)
                        .frame(width: 300, height: 50)
                    TextField("Type Here...", text: $answer3)
                        .frame(width: 300, height: 50)
                }
                
                HStack{
                    Button{
                        clear()
                    } label :{ZStack{
                        Circle()
                            .fill(Color.white)
                            .frame(width: 90, height: 70)
                        Text("Clear")
                            .font(.system(size: 20))
                            .padding()
                            .padding()
                    }
                    }
                    
                    Button {
                        Submit ( answer1: text, answer2: answer2, answer3: answer3)
                        
                        showAlert.toggle()
                        print(counter)
                        
                        
                    } label: { ZStack{
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.color)
                            .frame(width: 200, height: 70)
                        Text("Submit")
                            .font(.system(size: 40))
                            .foregroundColor(Color.white)
                            .alert(isPresented: $showAlert) {
                                if  counter == 3{
                                    Alert(title: Text("Correct"), message: Text("Congrats!"), dismissButton: .default(Text("OK")))
                                    
                                    
                                }
                                
                                else {
                                    Alert(title: Text("Wrong!"), message: Text("Try again"), dismissButton: .default(Text("OK")))
                                }
                                
                            }
                    }
                    }
                    
                }
            }
        }
    }
     func Submit(answer1: String, answer2: String, answer3: String){
         let answer1 = answer1.lowercased()
         let answer2 = answer2.lowercased()
         let answer3 = answer3.lowercased()
        
         let rope = "rope"
         let wheel = "wheel"
         let axle = "axle"
         let answerArr:[String] = [rope, wheel, axle]
        if answerArr.contains(answer1){
            counter += 1
            print("found \(answer1)")
        }
        if answerArr.contains(answer2){
            counter += 1
            print("found \(answer2)")
        }
        if answerArr.contains(answer3){
            counter += 1
            
            print("found \(answer3)")
        }
    
    switch counter{
    case 3:
        print( "You got \(counter) correct!")
    default: print( "try again")
    }

}
    func clear(){
        text = ""
        answer2 = ""
        answer3 = ""
        counter = 0
    }
        
            
        }
        

#Preview {
    QuizPage()
}
