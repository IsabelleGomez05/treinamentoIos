//
//  estruturaReutilizavel.swift
//  componenteSwiftUi
//
//  Created by isagomez on 23/04/26.
//

import SwiftUI


struct Card: View {
    
    let name: String
    let idade: String
    
    //Extrair primeira letra do nome
    var inicial: String {
        String(name.prefix(1))
    }
    
    var body: some View {
        HStack{
            //circulo e inicial do nome
            ZStack{
                Circle()
                    .fill(Color.blue.opacity(0.7))
                    .frame(width: 50, height: 50)
                
                Text(inicial)
                    .font(.title2)
                    .foregroundColor(.white)
            }
            
            VStack{
                Text(name)
                    .font(.headline)
                Text(idade)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
            }
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(10)
        .shadow(color: .black, radius: 5, x: 0, y: 2)
    }
    
}
      
    
struct estruturaReutilizavel: View {
    
    var body: some View {
        VStack{
            Card(name: "Isabelle", idade: "30")
            Card(name: "Gustavo", idade: "35")
        }
        
    }
}

#Preview {
    estruturaReutilizavel()
}
