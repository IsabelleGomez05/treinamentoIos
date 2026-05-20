//
//  CadastroViewModel.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import Foundation
import Combine
import SwiftUI
import CoreData

class CadastroViewModel: ObservableObject {
    
    //funcao remover pessoas
    public func deleteDespesa(offsets: IndexSet, despesas: FetchedResults<Despesa>, context: NSManagedObjectContext) {
        
        //percorrer o parametro offsets
        for index in offsets {
            context.delete(despesas[index])
        }
        
        // executar açao
        try? context.save()
    }

}

