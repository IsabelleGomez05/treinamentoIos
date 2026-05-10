//
//  CarrinhoVeiModel.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 10/05/26.
//

import Foundation
import Combine

class CarrinhoViewModel: ObservableObject {
    
    @Published var itens: [ItemCarrinho] = []
    
    // calcula automaticamente
    var totalCarrinho: Double {
        itens.reduce(0) { $0 + $1.subtotal }  // usa o subtotal de cada item
    }
    
    var quantidadeItens: Int {
        itens.reduce(0) { $0 + $1.quantidadeSelecionada }
    }
    
    func adicionarItem(produto: any ProdutoProtocol, quantidade: Int = 1) {
        // Verifica se já existe no carrinho
        if let index = itens.firstIndex(where: { $0.produtoNome == produto.nome }) {
            var itemExistente = itens[index]
            itemExistente.quantidadeSelecionada += quantidade
            itens[index] = itemExistente
        } else {
            let novoItem = ItemCarrinho(produto: produto, quantidadeSelecionada: quantidade)
            itens.append(novoItem)
        }    }
    
    func removerDoCarrinho(item: ItemCarrinho) {
        itens.removeAll(where: { $0.id == item.id })
    }
    
    func aumentarQuantidade(itemId: UUID) {
        if let index = itens.firstIndex(where: { $0.id == itemId }) {
            var novoItem = itens[index]
            novoItem.quantidadeSelecionada += 1
            itens[index] = novoItem
        } else {
            itens.forEach { print("   - \($0.id)") }
        }
    }
    
    func diminuirQuantidade(itemId: UUID) {
        if let index = itens.firstIndex(where: { $0.id == itemId }) {
            let quantidadeAtual = itens[index].quantidadeSelecionada
            if quantidadeAtual <= 1 {
                itens.remove(at: index)
            } else {
                var novoItem = itens[index]
                novoItem.quantidadeSelecionada -= 1
                itens[index] = novoItem
            }
        } else {
            print("❌ Item não encontrado!")
        }
    }
    
    func atualizarQuantidade(item: ItemCarrinho, novaQuantidade: Int) {
        if let index = itens.firstIndex(where: { $0.id == item.id }) {
            if novaQuantidade <= 0 {
                removerDoCarrinho(item: item)
            } else {
                // Cria uma cópia modificada do item
                var itemAtualizado = itens[index]
                itemAtualizado.quantidadeSelecionada = novaQuantidade
                itens[index] = itemAtualizado
            }
        }
    }
    
    func limparCarrinho() {
            itens.removeAll()
        }
}
