//
//  CreateModels.swift
//  AngelAndDevil
//
//  Created by Mehrad Faridan on 2024-09-29.
//

import SwiftUI
import RealityKit
import RealityKitContent
import ARKit

@MainActor
@Observable
class CreateModel {
    
    public func createDevil () async -> Entity{
        
        guard let devilModel = try? await Entity(named: "Devil", in: realityKitContentBundle)
        
        else{
            fatalError("Could not load devil scene")
        }
        
        return devilModel
        
    }
    
    public func createAngel () async -> Entity{
        
        guard let angelModel = try? await Entity(named: "Angel", in: realityKitContentBundle)
        
        else{
            fatalError("Could not load angel scene")
        }
        
        return angelModel
        
    }
    
}
