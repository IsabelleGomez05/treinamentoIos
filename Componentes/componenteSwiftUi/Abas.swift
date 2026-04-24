//
//  Abas.swift
//  componenteSwiftUi
//
//  Created by isagomez on 20/04/26.
//

import SwiftUI

struct Abas: View {
    var body: some View {
        TabView{
            
            VStack{
                Text("Aba1")
            }
            .frame(maxWidth:  .infinity, maxHeight:  .infinity)
            .background(Color.cyan)
            
            VStack{
                Text("Aba2")
            }.frame(maxWidth:  .infinity, maxHeight:  .infinity)
                .background(Color.indigo)
        

            
        }
        .tabViewStyle(.page)
        .ignoresSafeArea()
    }
}

#Preview {
    Abas()
}
