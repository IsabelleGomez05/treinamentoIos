//
//  AtividadeNivelamentoPersiste_nciadeDadosApp.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import SwiftUI
import CoreData

@main
struct PersistenciaCoreDataApp: App {
    
    //criar referencia do PersistenceController
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
            
            //injetar core data
                .environment(\.managedObjectContext, persistenceController.container.viewContext)

        }
    }
}
