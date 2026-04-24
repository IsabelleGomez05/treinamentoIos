//
//  Atividade2.swift
//  componenteSwiftUi
//
//  Created by isagomez on 16/04/26.
//

import SwiftUI

func converterParaDouble(valor: String) -> Double {
    return Double(valor) ?? 0
}

func desconto(valor: String, pg: String) -> Double{
    let valorDouble = converterParaDouble(valor: valor)
    
    if (valorDouble > 1000 && pg == "Pix"){
        let desconto = valorDouble * 0.05
        return  desconto
    }
    return 0
}

struct Atividade2: View {
    @State var produto: String = ""
    @State var valor: String = ""
    @State var pg: String = ""
    
    
    var body: some View {
       
        TextField("Digite o nome do produto", text: $produto)
        TextField("Digite o valor", text: $valor)
        TextField("Digite a forma de pagamento", text: $pg)
        
    
        
        let desconto = desconto(valor: valor, pg: pg)
        
        
        VStack {
            Text("\(produto): \(desconto)")
           
        }
        
    }
}

#Preview {
    Atividade2()
}
