//
//  ProdutoViewModel.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import Foundation
import Combine
import SwiftUI

class ProdutoCachorroViewModel: ObservableObject {
    
    @Published var produtos: [ProdutoCachorro] = []
    
    init() {
        addProduto(produto: ProdutoCachorro(nome: "Shampo", preco: 15.50, quantidade: 18))
        addProduto(produto: ProdutoCachorro(nome: "Bola", preco: 1.50, quantidade: 12))
        addProduto(produto: ProdutoCachorro(nome: "Cama", preco: 150.50, quantidade: 9))
    }
    
    func addProduto(produto: ProdutoCachorro) {
        self.produtos.append(produto)
    }
    
    func updateProduto(produto: ProdutoCachorro, nome: String, preco: Double, quantidade: Int) {
        guard let index = produtos.firstIndex(where: {
            $0.id == produto.id
        })else { return}
        
            
            produtos[index].nome = nome
            produtos[index].preco = preco
            produtos[index].quantidade = quantidade
        }
    
    func deleteProduto(at offsets: IndexSet) {
        produtos.remove(atOffsets: offsets)
    }
    
    
}
