//
//  ContentView.swift
//  trabalho2
//
//  Created by Thiago Ribeiro on 29/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var login = ""
    @State private var password = ""
    @State private var showAlert = false
    @State private var isLoggedIn = false
    
    var body: some View {
        if isLoggedIn {
            HomeView()
        } else {
            VStack(spacing: 25) {
                Image(systemName: "swift")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.orange)
                    .padding(.bottom, 20)
                
                Text("Acesso Restrito")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundColor(.gray)
                    TextField("Usuário", text: $login)
                        .textFieldStyle(.roundedBorder)
                        .autocapitalization(.none)
                }
                .padding(.horizontal)
                
                HStack {
                    Image(systemName: "lock.fill")
                        .foregroundColor(.gray)
                    SecureField("Senha", text: $password)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)
                
                Button(action: autenticar) {
                    HStack {
                        Text("Entrar")
                        Image(systemName: "arrow.right")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.top, 10)
            }
            .padding()
            .alert("Erro de Acesso", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Usuário ou senha inválidos.")
            }
        }
    }
    
    func autenticar() {
        if login == "thiago" && password == "123" {
            withAnimation {
                isLoggedIn = true
            }
        } else {
            showAlert = true
        }
    }
}

#Preview {
    ContentView()
}
