//
//  ContentView.swift
//  AngelAndDevil
//
//  Created by Mehrad Faridan on 2024-09-29.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ContentView: View {

    var body: some View {
        VStack {

            Spacer()
            
            Text("Hello, world!")

            ToggleImmersiveSpaceButton()
            
            Spacer()
            
        }
        .padding()
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(AppModel())
}
