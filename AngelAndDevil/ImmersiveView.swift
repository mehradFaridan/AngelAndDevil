//
//  ImmersiveView.swift
//  AngelAndDevil
//
//  Created by Mehrad Faridan on 2024-09-29.
//

import SwiftUI
import RealityKit
import RealityKitContent
import ARKit

// Initialize ARKit Session and hand tracking
let worldTracking = WorldTrackingProvider()
let session = ARKitSession()

struct ImmersiveView: View {

    @State var createModel = CreateModel()
    
    var body: some View {
        RealityView { content in
            // Add the initial RealityKit content
            
            let devil = await createModel.createDevil()
            content.add(devil)
            
            let angel = await createModel.createAngel()
            content.add(angel)
            
            
        } update: { content in
            
            Task{
                
                for await headAnchorUpdate in worldTracking.anchorUpdates {
                    
                    let headAnchor = headAnchorUpdate.anchor
                    
                    
                    
                    
                }
                
            }
        }
        
        .task {
            
            await runWorldTracking()
            
        }
    }
}

func runWorldTracking() async {
    do {
        try await session.run([worldTracking])
    } catch {
        print("Error \(error.localizedDescription)")
    }
}


#Preview(immersionStyle: .mixed) {
    ImmersiveView()
        .environment(AppModel())
}
