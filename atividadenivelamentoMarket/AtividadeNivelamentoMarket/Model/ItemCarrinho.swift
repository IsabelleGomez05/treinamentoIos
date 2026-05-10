//
//  ItemCarrinho.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 10/05/26.
//

import Foundation

struct ItemCarrinho: Identifiable {
    let id: UUID = UUID()
    let produtoNome: String
    let produtoPreco: Double
    var quantidadeSelecionada: Int
    
    // Computed property para calcular o subtotal deste item
    var subtotal: Double {
        return produtoPreco * Double(quantidadeSelecionada)
    }
    
    // Inicializador que recebe qualquer produto que conforme ao ProdutoProtocol
    init(produto: any ProdutoProtocol, quantidadeSelecionada: Int = 1) {
        self.produtoNome = produto.nome
        self.produtoPreco = produto.preco
        self.quantidadeSelecionada = quantidadeSelecionada
    }
}
