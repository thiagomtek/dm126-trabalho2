//
//  HomeView.swift
//  trabalho2
//
//  Created by Thiago Ribeiro on 29/11/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.seal.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.green)
            
            Text("Bem-vindo ao Sistema")
                .font(.largeTitle)
                .fontWeight(.bold)
        }
    }
}

#Preview {
    HomeView()
}
