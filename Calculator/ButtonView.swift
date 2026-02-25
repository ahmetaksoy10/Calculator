//
//  ButtonView.swift
//  Calculator
//
//  Created by MacBook Pro on 25.02.2026.
//

import SwiftUI

struct ButtonView: View {
    
    enum ButtonStyleType {
        case number
        case operation
        case function
    }
    
    let action: () -> Void
    let title: String?
    let systemImage: String?
    let style: ButtonStyleType
    let size: CGFloat
    
    private var backgroundColor: Color {
        switch style {
        case .function:
            return Color.gray.opacity(0.7)
        case .operation:
            return Color.orange
        case .number:
            return Color.gray.opacity(0.4)
        }
    }
    
    var body: some View {
        Button {
            action()
        } label: {
            ZStack {
                Circle()
                    .fill(backgroundColor)
                    .frame(width: size, height: size)
                
                if let title = title {
                    Text(title)
                        .font(.system(size: size * 0.35))
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                }
                
                if let systemImage = systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: size * 0.35))
                        .foregroundStyle(.white)
                }
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack(spacing: 20) {
        ButtonView(action: {}, title: "7", systemImage: nil, style: .number, size: 80)
        ButtonView(action: {}, title: "+", systemImage: nil, style: .operation, size: 80)
        ButtonView(action: {}, title: nil, systemImage: "delete.left", style: .function, size: 80)
    }
    .padding()
    .background(Color.black)
}
