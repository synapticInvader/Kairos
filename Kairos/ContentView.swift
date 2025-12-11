//
//  ContentView.swift
//  Kairos
//
//  Created by Raga Mamidipaka on 12/11/25.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        // The visible content inside the Expanded Notch
        Color.clear
            .frame(width: 350, height: 75)
            .overlay(
                // Example content to show it's working
                Text("Kairos")
                    .font(.headline)
                    .foregroundStyle(.white)
            )
    }
}

#Preview {
    ContentView()
}
