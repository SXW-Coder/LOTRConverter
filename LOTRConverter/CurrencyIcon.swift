//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by 宋晓伟 on 2025/12/12.
//

import SwiftUI

struct SelectCurrency: View {
    var body: some View {
        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            VStack {
                Text("Select the currency you are starting with:")
                    .fontWeight(.bold)
                
                ZStack(alignment:  .bottom) {
                    Image(.copperpenny)
                        .resizable()
                        .scaledToFit()
                    Text("Copper Penny")
                        .padding(3)
                        .font(.caption)
                        .frame(maxWidth: .infinity)
                        .background(.brown.opacity(0.75))
                }
                .padding(3)
                .frame(width: 100,height: 100)
                .background(.brown)
                .clipShape(.rect(cornerRadius: 25))
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
            }
            .padding()
            .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    SelectCurrency()
}
