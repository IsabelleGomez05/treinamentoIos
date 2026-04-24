//
//  Atividade8.swift
//  componenteSwiftUi
//
//  Created by isagomez on 18/04/26.
//

import SwiftUI

struct Atividade8: View {
    @State private var nome: String = ""
    @State private var nomeRemover: String = ""
    @State var nomesCadastrados: [String] = []
    @State var isDarkMode: Bool = false
    
    var body: some View  {
        
        
        Button("Modo Noturno") {
            isDarkMode.toggle()
        }
        .padding()
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(8)
        
   
        VStack {
            TextField("Digite o nome que deseja cadastrar", text: $nome)
            
            Button("Cadastrar") {
                nomesCadastrados.append(nome)
                nome = ""
                
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
            
            
            TextField("Digite o nome que deseja remover", text: $nomeRemover)
            Button("Remover") {
                if let indice = nomesCadastrados.firstIndex(of: nomeRemover) {
                    nomesCadastrados.remove(at: indice)
                    nomeRemover = ""
                }
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
        .preferredColorScheme(isDarkMode ? .dark: .light)
        
        List(nomesCadastrados, id: \.self) {
            nome in Text(nome)
        }
        
      
        
    }
    
    
}

#Preview {
    Atividade8()
}
