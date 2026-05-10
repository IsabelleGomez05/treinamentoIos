//
//  CarrinhoView.swift
//  AtividadeNivelamentoMarket
//
//  Created by isagomez on 10/05/26.
//

import SwiftUI

struct CarrinhoView: View {
    @ObservedObject var viewModel: CarrinhoViewModel
    @Environment(\.dismiss) var dismiss
    @State private var mostrarSucesso = false
    
    var body: some View {
        NavigationStack {
            if viewModel.itens.isEmpty {
                // Tela quando o carrinho está vazio
                ContentUnavailableView(
                    "Carrinho vazio",
                    systemImage: "cart",
                    description: Text("Adicione produtos ao carrinho para começar suas compras")
                )
            } else {
                // Lista de itens no carrinho
                List {
                    ForEach(viewModel.itens, id: \.id) { item in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.produtoNome)
                                    .font(.headline)
                                Text("R$ \(item.produtoPreco, specifier: "%.2f") /un")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            // Controles de quantidade
                            HStack(spacing: 12) {
                                Button {
                                    viewModel.diminuirQuantidade(itemId: item.id)
                                } label: {
                                    Image(systemName: "minus.circle.fill")
                                        .foregroundColor(.red)
                                        .font(.title3)
                                }
                                .buttonStyle(BorderlessButtonStyle())
                                
                                Text("\(item.quantidadeSelecionada)")
                                    .font(.headline)
                                    .frame(width: 30)
                                
                                Button {
                                    viewModel.aumentarQuantidade(itemId: item.id)
                                } label: {
                                    Image(systemName: "plus.circle.fill")
                                        .foregroundColor(.green)
                                        .font(.title3)
                                }
                                .buttonStyle(BorderlessButtonStyle())
                            }
                            
                            // Subtotal do item
                            Text("R$ \(item.subtotal, specifier: "%.2f")")
                                .font(.headline)
                                .foregroundColor(.blue)
                                .frame(width: 90, alignment: .trailing)
                        }
                        .padding(.vertical, 4)
                    }
                    .onDelete { indexSet in
                        indexSet.forEach { index in
                            if index < viewModel.itens.count {
                                viewModel.removerDoCarrinho(item: viewModel.itens[index])
                            }
                        }
                    }
                    
                    // Seção do total
                    Section {
                        HStack {
                            Text("Total")
                                .font(.title2)
                                .bold()
                            Spacer()
                            Text("R$ \(viewModel.totalCarrinho, specifier: "%.2f")")
                                .font(.title2)
                                .bold()
                                .foregroundColor(.green)
                        }
                        .padding(.vertical, 8)
                        
                        Button {
                            mostrarSucesso = true
                        } label: {
                            Text("Finalizar Compra")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                        .listRowBackground(Color.clear)
                    }
                }
                .navigationTitle("Carrinho")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Fechar") {
                            dismiss()
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(role: .destructive) {
                            viewModel.limparCarrinho()
                        } label: {
                            Label("Limpar", systemImage: "trash")
                        }
                    }
                }
                .alert("Compra realizada com sucesso!", isPresented: $mostrarSucesso) {
                    Button("OK") {
                        viewModel.limparCarrinho()
                        dismiss()
                    }
                } message: {
                    Text("Seu pedido foi processado e em breve chegará até você!")
                }
            }
        }
    }
}

#Preview {
    CarrinhoView(viewModel: CarrinhoViewModel())
}
