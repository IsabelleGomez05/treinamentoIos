//
//  MesesDespesasView.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import SwiftUI
import CoreData

struct MesesDespesasView: View {
    
    @StateObject var mesesView = MesesDespesasViewModel()
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(mesesView.meses, id: \.self){
                    mes in NavigationLink{
                        CadastroView(mes: mes).navigationTitle(mes)
                    }label: {
                        Text(mes)
                    }
                }
            }.navigationTitle("Despesas mensais")
        }
    }
}

#Preview {
    MesesDespesasView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
