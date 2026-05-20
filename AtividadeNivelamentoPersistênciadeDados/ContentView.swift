//
//  ContentView.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import SwiftUI
import CoreData

struct ContentView: View {

    var body: some View {
        NavigationStack {
            LoginView()
        }
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
