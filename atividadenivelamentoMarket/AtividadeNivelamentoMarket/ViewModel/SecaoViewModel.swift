//
//  SecaoViewModel.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import Foundation
import Combine
import SwiftUI

class SecaoViewModel: ObservableObject {
    
    @Published var secoes: [Secao] = []
    
    init() {
        addSecao(nome: "Cachorro", tipo: .cachorro)
        addSecao(nome: "Gato", tipo: .gato)
        addSecao(nome: "Exotico", tipo: .exotico)
        
    }
    
    func addSecao(nome: String, tipo: TipoAnimal) {
        let newSecao = Secao(nome: nome, tipo: tipo)
        secoes.append(newSecao)
    }
    
    func updatePerson(secao: Secao, name: String, city: String) {
        guard secoes.firstIndex(where: {
            $0.id == secao.id
            
        }) != nil else  { return }
        
      
    }
    
    func deletePerson(at offsets: IndexSet) {
        secoes.remove(atOffsets: offsets)
    }
    
}
