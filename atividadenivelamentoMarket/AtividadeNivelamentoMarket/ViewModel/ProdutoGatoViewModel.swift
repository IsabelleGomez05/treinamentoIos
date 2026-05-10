//
//  ProdutoGatoViewModel.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import Foundation
import Combine

class ProdutoGatoViewModel: ObservableObject {
    
    @Published var produtos: [ProdutoGato] = []
    
    init() {
        addProduto(produto: ProdutoGato(nome: "Arranhador", preco: 45.00, quantidade: 10))
        addProduto(produto: ProdutoGato(nome: "Ração Premium", preco: 89.90, quantidade: 25))
        addProduto(produto: ProdutoGato(nome: "Caixa de Areia", preco: 35.50, quantidade: 15))
    }
    
    func addProduto(produto: ProdutoGato) {
        self.produtos.append(produto)
    }
    
    func updateProduto(produto: ProdutoGato, nome: String, preco: Double, quantidade: Int) {
        guard let index = produtos.firstIndex(where: {
            $0.id == produto.id
        })else { return}
        
            
            produtos[index].nome = nome
            produtos[index].preco = preco
            produtos[index].quantidade = quantidade
        }
    
}
