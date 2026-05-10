//
//  SecaoView.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 08/05/26.
//

import SwiftUI

struct SecaoView: View {
    @StateObject var viewModel = SecaoViewModel()
    @StateObject var cachorroViewModel = ProdutoCachorroViewModel()
    @StateObject var gatoViewModel = ProdutoGatoViewModel()
    @StateObject var exoticoViewModel = AnimalExoticoViewModel()
    @State private var showingSheet = false
    @StateObject var carrinho = CarrinhoViewModel()
    
    var body: some View {
        
        
        NavigationStack {
            List {
                ForEach(viewModel.secoes) { secao in
                    NavigationLink(secao.nome) {
                        List {
                            switch secao.tipo {
                            case .cachorro:
                                ForEach(cachorroViewModel.produtos) { produto in
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(produto.nome)
                                                .font(.headline)
                                            Text("R$ \(produto.preco, specifier: "%.2f")")
                                                .font(.subheadline)
                                            Text("Estoque: \(produto.quantidade)")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Spacer()
                                        
                                        Button {
                                            carrinho.adicionarItem(produto: produto)
                                        } label: {
                                            Image(systemName: "plus.circle.fill")
                                                .foregroundColor(.blue)
                                                .font(.title2)
                                        }
                                    }
                                    .padding(.vertical, 4)
                                }
                            case .gato:
                                ForEach(gatoViewModel.produtos) { produto in
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(produto.nome)
                                                .font(.headline)
                                            Text("R$ \(produto.preco, specifier: "%.2f")")
                                                .font(.subheadline)
                                            Text("Estoque: \(produto.quantidade)")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Spacer()
                                        
                                        Button {
                                            carrinho.adicionarItem(produto: produto)
                                        } label: {
                                            Image(systemName: "plus.circle.fill")
                                                .foregroundColor(.blue)
                                                .font(.title2)
                                        }
                                    }
                                    .padding(.vertical, 4)
                                }
                            case .exotico:
                                ForEach(exoticoViewModel.produtos) { produto in
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(produto.nome)
                                                .font(.headline)
                                            Text("R$ \(produto.preco, specifier: "%.2f")")
                                                .font(.subheadline)
                                            Text("Estoque: \(produto.quantidade)")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Spacer()
                                        
                                        Button {
                                            carrinho.adicionarItem(produto: produto)
                                        } label: {
                                            Image(systemName: "plus.circle.fill")
                                                .foregroundColor(.blue)
                                                .font(.title2)
                                        }
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                        }
                        .navigationTitle(secao.nome)
                    }
                
                }
                
            }
            .navigationTitle("Seções Pet ")
            .toolbar {
                Button{
                    showingSheet = true
                } label: {
                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "cart.fill")
                        
                        if carrinho.quantidadeItens > 0 {
                            Text("\(carrinho.quantidadeItens)")
                                .font(.caption2)
                                .bold()
                                .foregroundColor(.white)
                                .frame(minWidth: 16, minHeight: 16)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 10, y: -8)
                        }
                    }
                }
                
            }
            .sheet(isPresented: $showingSheet) {
                CarrinhoView(viewModel: carrinho)
            }
        }
    }
}

#Preview {
    SecaoView()
}
