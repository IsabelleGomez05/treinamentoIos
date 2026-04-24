//
//  Lista.swift
//  componenteSwiftUi
//
//  Created by isagomez on 15/04/26.
//

import SwiftUI

struct Lista: View {
    
    //vetor de nomes
    let nomes = ["Alice", "Bob", "Carla", "David", "Édith", "Alice"]
    
    struct Pessoa: Identifiable {
        var id: UUID = UUID()
        var nome: String
        var idade: Int
    }
    
    //vetor de pessoas
    
    let pessoas = [
        Pessoa(nome: "Isabelle", idade: 30),
        Pessoa(nome: "Isobel", idade: 28),
        Pessoa(nome: "Christine", idade: 26)
    ]
    
    var body: some View {
        
        //1 lista |.self quando n tem repetiçao do nome
        List(nomes, id: \.self) {
            nome in Text(nome)
        }
        .listStyle(.plain)
        
        //2 Lista
        List(nomes.indices, id: \.self){
            indice in Text("\(indice) - \(nomes[indice])")
        }
        
        
        //3 lista
        List(pessoas) {
            p in Text("\(nome) - \(p.idade)")
            
        }
        
        
            
    }
}

#Preview {
    Lista()
}
