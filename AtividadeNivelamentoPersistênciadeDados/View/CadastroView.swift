//
//  CadastroView.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import SwiftUI
import CoreData

struct CadastroView: View {
    
    @Environment(\.managedObjectContext) var managedObjectContext

    @StateObject var cadastroViewModel = CadastroViewModel()
    
    var mes: String?
    
    @FetchRequest var despesas: FetchedResults<Despesa>
    
    init(mes: String? = nil) {
        self.mes = mes
        
        if let mes = mes {
            _despesas = FetchRequest<Despesa>(
                sortDescriptors: [],
                predicate: NSPredicate(format: "mes == %@", mes)
            )
        } else {
            _despesas = FetchRequest<Despesa>(
                sortDescriptors: []
            )
        }
    }
    
    var body: some View {
        NavigationStack{
            List {
                ForEach(despesas) { despesa in
                    NavigationLink{
                        FormDespesasView(despesa: despesa, mes: mes)
            
                    } label: {
                        VStack{
                            Text(despesa.nomeDespesa!)
                        }
                    }
                }
                .onDelete(perform: deleteDespesa)
            }
            .navigationTitle("Despesas Cadastradas")
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    NavigationLink{
                      FormDespesasView(despesa: nil, mes: mes)
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    private func deleteDespesa(offsets: IndexSet) {
        cadastroViewModel.deleteDespesa(offsets: offsets, despesas: despesas, context: managedObjectContext)
    }
}

#Preview {
    CadastroView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
