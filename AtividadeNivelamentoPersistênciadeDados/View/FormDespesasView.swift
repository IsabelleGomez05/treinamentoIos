//
//  FormDespesasView.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import SwiftUI
import CoreData

struct FormDespesasView: View {
    
    @Environment(\.managedObjectContext)
    private var viewContext
    
    @Environment(\.dismiss)
    private var dismiss
    
    private var despesa: Despesa?
    private var mesParam: String?
    
    @State private var nome: String = ""
    @State private var valor: Float = 0
    @State private var mes: String = ""
    
    init(despesa: Despesa? = nil, mes: String? = nil) {
      self.despesa = despesa
      self.mesParam = mes
    }
    
    //funcao para efetuar o cadastro ou alteracao
    private func salvar(){
        let currentDespesa = despesa ?? Despesa(context: viewContext)
        
        if despesa == nil {
            currentDespesa.id = UUID()
        }
        
        currentDespesa.nomeDespesa = nome
        currentDespesa.valorDespesa = valor
        currentDespesa.mes = mes
        
        try? viewContext.save()
        dismiss()
        
    }
    
    var body: some View {
        
        Form{
            TextField("Despesa", text: $nome)
            TextField("Valor", value: $valor, formatter: NumberFormatter.init())
         
            Button{
                salvar()
            } label: {
                Text("Salvar")
            }
        }
        .navigationTitle("Cadastrar despesa")
        .onAppear {
            if let despesa = despesa {
                self.nome = despesa.nomeDespesa ?? ""
                self.valor = despesa.valorDespesa
                self.mes = despesa.mes ?? ""
            } else if let mesParam = mesParam {
                self.mes = mesParam
            }
        }
    }
}

#Preview {
    NavigationStack {
        FormDespesasView()
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
}
