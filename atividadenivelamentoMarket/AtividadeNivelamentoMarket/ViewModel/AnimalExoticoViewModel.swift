//
//  AnimalExoticoViewModel.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import Foundation
import Combine

class AnimalExoticoViewModel: ObservableObject {
    
    @Published var produtos: [AnimalExotico] = []
    
    init() {
        addProduto(produto: AnimalExotico(nome: "Terrário", preco: 250.00, quantidade: 5))
        addProduto(produto: AnimalExotico(nome: "Aquecedor", preco: 120.00, quantidade: 8))
        addProduto(produto: AnimalExotico(nome: "Substrato Especial", preco: 45.00, quantidade: 20))
    }
    
    func addProduto(produto: AnimalExotico) {
        self.produtos.append(produto)
    }
    
    func updateProduto(produto: AnimalExotico, nome: String, preco: Double, quantidade: Int) {
        guard let index = produtos.firstIndex(where: {
            $0.id == produto.id
        })else { return}
        
            
            produtos[index].nome = nome
            produtos[index].preco = preco
            produtos[index].quantidade = quantidade
        }
    
}
