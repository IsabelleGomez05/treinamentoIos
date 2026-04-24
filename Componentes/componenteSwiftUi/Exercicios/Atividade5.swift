//
//  Atividade5.swift
//  componenteSwiftUi
//
//  Created by isagomez on 16/04/26.
//

import SwiftUI

struct Atividade5: View {
    @State var resposta: String = ""
    @State var numeroAleatorio: Int = 0
    @State var tentativas: Int = 0
    @State var resultado: String = ""
    
    var body: some View {
        
       
        VStack {
            
            Button("Gerar numero") {
                numeroAleatorio = Int.random(in: 1...100)
                tentativas = 0
                resposta = ""
                resultado = ""
            }
            
           
            
            TextField("Digite aqui o seu palpite", text: $resposta)
                .padding()
            
            Button("Verificar") {
                let palpite = Int(resposta) ?? 0
                
                if palpite == 0 {
                    resultado = "Digite um número válido"
                } else {
                    tentativas += 1
                    
                    if palpite == numeroAleatorio {
                        Text("Tentativas: \(tentativas)")
                            .font(.headline)
                        resultado = "Acertou em \(tentativas) tentativa(s)! Número: \(numeroAleatorio)"
                    } else if abs(palpite - numeroAleatorio) <= 5 {
                        resultado = "Muito perto! Diferença de até 5"
                    } else if abs(palpite - numeroAleatorio) <= 10 {
                        resultado = "Perto! Diferença entre 6 e 10"
                    } else if abs(palpite - numeroAleatorio) <= 15 {
                        resultado = "Longe! Diferença entre 11 e 15"
                    } else {
                        resultado = "Muito longe!"
                    }
                }
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            
            if !resultado.isEmpty {
                Text(resultado)
                    .padding()
                    .foregroundColor(.black)
            }
        }
        .padding()
        
        
    }
}


#Preview {
    Atividade5()
}
