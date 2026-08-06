//
//  EmptyListView.swift
//  TodoList
//
//  Created by mac on 18/06/2026.
//

internal import SwiftUI

struct EmptyListView: View {
    
    @State var animate:Bool = false
    let secondaryAccentColor = Color("SecondaryAccentColor")
    
    var body: some View {
        ScrollView {
            VStack(spacing: 10){
                Text("Hi there!")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Are you a serious person? Please add some tasks! for your day")
                    .padding(.bottom,20)
                NavigationLink(destination: {
                    AddItemView()
                }, label: {
                    Text("Add some tasks✌️")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(animate ? secondaryAccentColor: Color.accentColor)
                        .cornerRadius(10)
                                    }
                ).padding(
                    .horizontal, animate ? 30 :50
                )
                .scaleEffect(animate ? 1.2 : 1.0)
                .offset(y:animate ? -7 : 0)
                .shadow(color: animate ? secondaryAccentColor.opacity(0.7) : Color.accentColor.opacity(0.7), radius: animate ?30 : 10
                ,
                x: 0,
                y: animate ? 50 : 30
                )
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity)
                .multilineTextAlignment(.center)
                .padding(20)
                .onAppear(perform: animateButton)
}
      
        .navigationTitle("Todo list📝")
    }
    
    func animateButton(){
        guard !animate else {return}
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(
                Animation.easeInOut(duration: 2.0)
                    .repeatForever()
            ) {
                self.animate.toggle()
            }
        }
      }
}

#Preview {
    NavigationView {
        EmptyListView()
    }
}
