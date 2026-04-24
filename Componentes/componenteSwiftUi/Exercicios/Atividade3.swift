//
//  Atividade3.swift
//  componenteSwiftUi
//
//  Created by isagomez on 16/04/26.
//

import SwiftUI

struct Atividade3: View {
    @State private var Ana: Int = 0
    @State private var Milena: Int = 0
    @State private var Jordana: Int = 0
    @State private var vencedor: String = ""

    func vencedor(candidato1: Int, candidato2: Int, candidato3: Int) -> String {
        if candidato1 > candidato2 && candidato1 > candidato3 {
            return "Ana Paula  venceu"
        } else if candidato2 > candidato1 && candidato2 > candidato3 {
            return "Milena venceu"
        } else if candidato3 > candidato1 && candidato3 > candidato2 {
            return "Jordana venceu"
        } else {
            return "Empate"
        }
    }
    
    var body: some View {
        
        VStack {
            Text("Vote no seu candidato")
            
            Button("Napaula") { Ana += 1 }
                .padding(15)
                .background(Color.blue)
                .foregroundColor(.white)
            Button("Milena") { Milena += 1 }
                .padding(15)
                .background(Color.blue)
                .foregroundColor(.white)
            Button("Jordana") { Jordana += 1 }
                .padding(15)
                .background(Color.blue)
                .foregroundColor(.white)
            
            Button("Finalizar votação") {
                vencedor = self.vencedor(candidato1: Ana, candidato2: Milena, candidato3: Jordana)
            }
            .padding(15)
            .background(Color.green)
            .foregroundColor(.white)
            
            if !vencedor.isEmpty {
                Text(vencedor)
                    .font(.title)
                    .padding()
            }
        }
    }
}

#Preview {
    Atividade3()
}
