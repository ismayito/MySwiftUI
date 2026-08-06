//
//  EmptyListView.swift
//  TodoList
//
//  Created by mac on 18/06/2026.
//

internal import SwiftUI

struct EmptyListView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 10){
                Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Are you a seriuos person? Please add some tasks! for your day")
                NavigationLink(destination: {
                    AddItemView()
                }, label: {
                    Text("Add some tasks✌️")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(Color.blue)
                        .cornerRadius(10)
                })
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity)
                .multilineTextAlignment(.center)
                .padding(20)
}
      
        .navigationTitle("List title")
    }
        
}

#Preview {
    NavigationView {
        EmptyListView()
    }
}
