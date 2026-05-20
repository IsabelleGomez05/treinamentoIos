//
//  LoginView.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import SwiftUI

struct LoginView: View {
    
    
    @AppStorage("emailSalvo")
    var emailSalvo: String = ""
    
    @Environment(\.dismiss) var dismiss
    
    @State private var emailText: String = ""
    @State private var senha: String = ""
    @State private var salvarEmail = false
    @State private var mostrarAlerta: Bool = false
    @State private var navegarParaMeses = false
    
    var body: some View {
        VStack(spacing: 20){
            
            Text("Login")
                .font(Font.largeTitle.bold())
            
            TextField("Digite seu email", text: $emailSalvo)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
            
            SecureField("Digite sua senha", text: $senha)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
            
            Toggle("Lembre de mim", isOn: $salvarEmail)
            
            Button("Entrar") {
                
                if (senha.elementsEqual("123456")) {
                    navegarParaMeses = true
                } else {
                    mostrarAlerta = true
                }
                
                if(salvarEmail){
                    emailSalvo = emailText
                    senha = ""
                }
                
                if(!salvarEmail){
                    emailSalvo = ""
                    senha = ""
                }
              
            }
            .padding()
            .onAppear() {
                emailText = emailSalvo
                salvarEmail = !emailSalvo.isEmpty
            }
           
        }
        .navigationDestination(isPresented: $navegarParaMeses) {
            MesesDespesasView()
        }
        .alert("Senha vazia ou incorreta", isPresented: $mostrarAlerta){
            Button("OK"){
                dismiss()
            }
        }
    }
    
}
#Preview {
    NavigationStack {
        LoginView()
    }
}
