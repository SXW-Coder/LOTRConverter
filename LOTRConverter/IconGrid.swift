//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by 宋晓伟 on 2025/12/12.
//

import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) private var dismiss
    @State var currency : Currency
    var body: some View {
        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            VStack {
                Text("Select the currency you are starting with: \(Currency.goldPiece.rawValue)")
                    .fontWeight(.bold)
                
//                ZStack(alignment:  .bottom) {
//                    Image(.copperpenny)
//                        .resizable()
//                        .scaledToFit()
//                    Text("Copper Penny")
//                        .padding(3)
//                        .font(.caption)
//                        .frame(maxWidth: .infinity)
//                        .background(.brown.opacity(0.75))
//                }
//                Currency icons
                LazyVGrid(columns: [GridItem(),GridItem()])
                {
                    ForEach(Currency.allCases) { currency in
                        if self.currency == currency{
                            CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                                .shadow(color: .black, radius: 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(lineWidth: 3)
                                        .opacity(0.5)
                                }
                        }
                        else {
                            CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                                .onTapGesture {
                                    self.currency = currency
                            }
                        }
                    }
                    
                }
        
                Text("Select the currency you would like to convert to:")
                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .padding()
            .multilineTextAlignment(.center)
            
        }
    }
}

#Preview {
    SelectCurrency(currency : .silverPiece)
}
