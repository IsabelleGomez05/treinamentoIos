//
//  Seletor.swift
//  componenteSwiftUi
//
//  Created by isagomez on 20/04/26.
//

import SwiftUI

struct Seletor: View {
    
    let opcoes = ["op1", "op2", "op3"]
    
    //armazenar opcoes selecionadas
    @State var opcao = "op1"
    var body: some View {
        
        VStack{
            Text("Opcao selecionada: \(opcao)")
            Picker(selection: $opcao, label: Text("Opcoes")){
                ForEach(opcoes, id: \.self){
                    Text($0)
                }
            }
        }
    }
}

#Preview {
    Seletor()
}
