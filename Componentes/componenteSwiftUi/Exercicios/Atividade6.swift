//
//  Atividade6.swift
//  componenteSwiftUi
//
//  Created by isagomez on 18/04/26.
//

import SwiftUI

struct Atividade6: View {
    @State private var tabuadaString: String = ""
    @State private var tabuada: Int = 0
    
    var body: some View {
        VStack {
            TextField("Digite o numero que deseja ver a tabuada", text: $tabuadaString)
                .keyboardType(.numberPad)  // Teclado numérico
            
            Button("Gerar Tabuada") {
                if let numero = Int(tabuadaString) {
                    tabuada = numero
                } else {
                    tabuada = 0  // Valor padrão se inválido
                }
            }
            
            if tabuada > 0 {
                ForEach(1...10, id: \.self) { i in
                    Text("\(tabuada) x \(i) = \(tabuada * i)")
                }
            }
        }
    }
}

#Preview {
    Atividade6()
}
