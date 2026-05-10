//
//  Produtos.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 10/05/26.
//

import Foundation

protocol ProdutoProtocol: Identifiable {
    var id: UUID { get }
    var nome: String { get set }
    var preco: Double { get set }
    var quantidade: Int { get set }
}
