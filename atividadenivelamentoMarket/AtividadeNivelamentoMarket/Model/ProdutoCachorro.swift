//
//  Produto.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import Foundation
import SwiftUI

struct ProdutoCachorro: ProdutoProtocol {
    let id: UUID = UUID()
    var nome: String
    var preco: Double
    var quantidade: Int
    
}
