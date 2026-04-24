//
//  Texto.swift
//  componenteSwiftUi
//
//  Created by isagomez on 14/04/26.
//

import SwiftUI

//estrutura do projeto (tela)
 struct Texto: View {
     var body: some View {
        VStack {
            Text("Aprendendo SwiftUi")
        }
    }
}

//pre visualizar
struct Texto_Previews: PreviewProvider {
    static var previews: some View {
        Texto()
            //.font(.largeTitle)
            .font(.custom("Arial", size: 36))
            .foregroundColor(.blue)
            .bold()
            .italic()
          //  .underline()
            .kerning(1)//espaçamento de caracteres
            .shadow(color: .red, radius: 5, x:5, y:4)
            .padding(15)
            .border(Color.blue, width: 3)
        
        Spacer()
            
    }
}


//#Preview {
//    Texto()
//}
