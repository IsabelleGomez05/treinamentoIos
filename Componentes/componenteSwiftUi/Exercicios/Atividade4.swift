//
//  Atividade4.swift
//  componenteSwiftUi
//
//  Created by isagomez on 16/04/26.
//

import SwiftUI



struct Atividade4: View {
    @State var palavra: String = ""
    @State var palavraRevertida: String = ""
    
    var body: some View {
        VStack {
            TextField("Digite uma palavra ou frase", text: $palavra)
            
            Button("Reverter") {
                palavraRevertida = String(palavra.reversed())
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
            
            if palavraRevertida == palavra {
                Text("Revertida: \(palavraRevertida)")
                    .padding()
            }
        }
        .padding()
    }
}

#Preview {
    Atividade4()
}
