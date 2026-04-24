//
//  Visibilidade.swift
//  componenteSwiftUi
//
//  Created by isagomez on 22/04/26.
//

import SwiftUI

struct Visibilidade: View {
    
    @State var visible: Bool = true
    var body: some View {
      
        VStack{
            
            //2° Exemplo - hidden
//            Rectangle()
//                .frame(width: 300, height: 150)
//                .foregroundColor(.blue)
//                .hidden()
//            
            
//            2° Exemplo - Condicional
//            if(visible) {
//            Rectangle()
//                    .frame (width: 300, height: 150)
//                    .foregroundColor(.green)
//            }
            
            //3° Exemplo - Condicional
            Rectangle()
                    .frame (width: 300, height: 150)
                    .foregroundColor(.green)
                    .opacity(visible ? 1 : 0)
                    .animation(
                        .linear(duration: 0.5),value:
                            visible
                    )
            
            Button("Clique aqui"){
                visible = !visible
            }
        }
        
        
    }
}

#Preview {
    Visibilidade()
}
