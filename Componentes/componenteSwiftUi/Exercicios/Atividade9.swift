//
//  Atividade9.swift
//  componenteSwiftUi
//
//  Created by isagomez on 18/04/26.
//

import SwiftUI
func convertCelciusToFarenheit(celsius: Int) -> Int {
    return celsius * 9/5
}

func convertParaInt(string: String) -> Int {
    return Int(string) ?? 0
}

struct Atividade9: View {
    
    @State private var valorCelcius: Int = 0
    @State private var valorCelciusString: String = ""
    @State private var resultado: String = ""
    var body: some View {
        
        VStack{
      
            TextField("Digite o valor a ser convertido", text: $valorCelciusString)
            
            Button("Converte valor"){
                let valor = convertParaInt(string: valorCelciusString)
                valorCelciusString = ""
                let valorConvertido = convertCelciusToFarenheit(celsius: valor)
                resultado = "\(valor) graus Celcius é igual a \(valorConvertido) em Farenheit"

        
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
            if !resultado.isEmpty {
                Text(resultado)
            }
            
        }
        
       
    }
    

}

#Preview {
    Atividade9()
}
