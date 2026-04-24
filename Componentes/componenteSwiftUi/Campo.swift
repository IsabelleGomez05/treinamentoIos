//
//  Campo.swift
//  componenteSwiftUi
//
//  Created by isagomez on 15/04/26.
//

import SwiftUI

struct Campo: View {
    var body: some View {
        
        //variavel para armazenar texto
        @State var texto = ""
        
        VStack{
            Text(texto)
            
            TextField("Digite algo", text: $texto)
                .padding(20)
                .textFieldStyle(.roundedBorder)
            
            TextField("Digite algo", text: $texto)
                .overlay(
                    Capsule().stroke(Color.red, lineWidth: 2)
                       
                )
            
            TextField("Digite algo", text: $texto)
                .padding(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 10).stroke(Color.blue, lineWidth: 2)
                       
                )
                .padding(.horizontal)
            
                
            TextField("Digite algo", text: $texto)
                .padding(.all)
                .overlay(
                    Rectangle()
                        .frame (height: 1),
                    alignment: .bottom)
                .padding(.horizontal)
            
            
            TextEditor(text: $texto)
                .scrollContentBackground(.hidden)
                .background(Color.gray)
                .frame(height: 200)
                                .overlay(
                    RoundedRectangle(cornerRadius: 10).stroke(Color.blue, lineWidth: 2)
                )
                .padding(.horizontal)
            SecureField("Digite algo", text: $texto)
                .padding(20)
                .textFieldStyle(.roundedBorder)
            
        }
        
    }
}

#Preview {
    Campo()
}
