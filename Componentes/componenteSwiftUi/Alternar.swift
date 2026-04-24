//
//  Alternar.swift
//  componenteSwiftUi
//
//  Created by isagomez on 15/04/26.
//

import SwiftUI

struct Alternar: View {
    
    @State var lampadaAcesa: Bool = true
    
    
    
    var body: some View {
        Text("Status: \(lampadaAcesa ? "Acesa" : "Apagada")")
        
        Toggle("Lampada", isOn: $lampadaAcesa)
            .tint(.blue)
            .frame(width: 300, height: 100)
    }
}

#Preview {
    Alternar()
}
