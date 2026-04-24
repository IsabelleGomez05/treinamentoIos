//
//  Atividades1.swift
//  componenteSwiftUi
//
//  Created by isagomez on 16/04/26.
//

import SwiftUI


func mediaNotas(nota1: Double, nota2: Double, nota3: Double) -> Double {
    return (nota1 + nota2 + nota3) / 3
}

func situacaoNotas(media: Double) -> String {
    return media >= 7 ? "Aprovado" : "Reprovado"
}

func converterParaDouble(nota: String) -> Double {
    return Double(nota) ?? 0
}

struct Atividades1: View {
    @State private var nota1: String = ""
    @State private var nota2: String = ""
    @State private var nota3: String = ""
    @State private var nome: String = ""
    
    var body: some View {
        TextField("Digite um nome", text: $nome)
        TextField("Digite um nota1", text: $nota1)
        TextField("Digite um nota2", text: $nota2)
        TextField("Digite um nota3", text: $nota3)
        
        let nota1 = converterParaDouble(nota: nota1)
        let nota2 = converterParaDouble(nota: nota2)
        let nota3 = converterParaDouble(nota: nota3)
        
        let media = mediaNotas(nota1: nota1, nota2: nota2, nota3: nota3)
        
        let situacao = situacaoNotas(media: media)
        
        VStack {
            Text("\(nome), situaçao \(situacao)")
                .padding(20)
                .textFieldStyle(.roundedBorder)
                
        }
        
    }
}

#Preview {
    Atividades1()
}
