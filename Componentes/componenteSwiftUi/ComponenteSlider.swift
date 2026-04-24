//
//  ComponenteSlider.swift
//  componenteSwiftUi
//
//  Created by isagomez on 20/04/26.
//

import SwiftUI

struct ComponenteSlider: View {
    
    @State var valor: Double = 20.0
    
    var body: some View {
        Text("Valor \(valor)")
            .font(.system(size: valor))
        
        Slider(value: $valor, in: 10...50)
    }
}

#Preview {
    ComponenteSlider()
}
