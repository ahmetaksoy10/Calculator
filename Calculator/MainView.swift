//
//  ContentView.swift
//  Calculator
//
//  Created by MacBook Pro on 25.02.2026.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        @State var text = ""
        GeometryReader {
            geometry in
            // Ekran genişliğinden sağ/sol padding'leri (örnek: 32)
            // ve aralarındaki boşlukları (örnek: 12 * 3 boşluk) çıkarıp 4'e bölüyoruz
            let spacing: CGFloat = 12
            let buttonSize = (geometry.size.width - (spacing * 3) - 32) / 4
            
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    
                    Text("0")
                        .foregroundStyle(.white)
                        .fontWeight(.bold)
                        .font(.largeTitle)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding()
                    HStack {
                        ButtonView(
                            action: {},
                            title: nil,
                            systemImage: "delete.left",
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "AC",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "%",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: nil,
                            systemImage: "divide",
                            style: .operation,
                            size: buttonSize
                        )
                    }
                    HStack{
                        ButtonView(
                            action: {},
                            title: "7",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "8",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "9",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "X",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }
                    HStack {
                        ButtonView(
                            action: {},
                            title: "4",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "5",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "6",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "-",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }
                    HStack {
                        ButtonView(
                            action: {},
                            title: "1",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "2",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "3",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "+",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }
                    HStack {
                        ButtonView(
                            action: {},
                            title: "+/-",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "0",
                            systemImage: nil,
                            style: .function, size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: ",",
                            systemImage: nil,
                            style: .function,
                            size: buttonSize
                        )
                        
                        ButtonView(
                            action: {},
                            title: "=",
                            systemImage: nil,
                            style: .operation,
                            size: buttonSize
                        )
                    }
                    
                }.padding(.bottom)
            }
        }

    }
}

#Preview {
    MainView()
}
