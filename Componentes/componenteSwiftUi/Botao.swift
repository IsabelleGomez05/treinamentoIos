//
//  Botao.swift
//  componenteSwiftUi
//
//  Created by isagomez on 14/04/26.
//

import SwiftUI

var nome = "isagomez"
let idade = 24

struct Botao: View {
    @State var alerta: Bool = false
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        
        Button("clique aqui"){ alerta = true}
            .padding(15)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .alert(
                "titulo do alerta",
                isPresented: $alerta
            ){
                Button("Ok", role: nil){}
            }
                message: {
                    Text("Alerta Isabelle")
            }
        }
        
}

#Preview {
    Botao()
}
