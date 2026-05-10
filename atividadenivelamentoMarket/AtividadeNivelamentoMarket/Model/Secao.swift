//
//  Secao.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import Foundation

struct Secao: Identifiable {
    var id: UUID = UUID()
    let nome: String
    let tipo: TipoAnimal
}
