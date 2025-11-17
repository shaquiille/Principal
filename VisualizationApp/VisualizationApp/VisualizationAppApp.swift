//
//  VisualizationAppApp.swift
//  VisualizationApp
//
//  Created by Principal
//  A learning app for mental visualization techniques
//

import SwiftUI

@main
struct VisualizationAppApp: App {
    @StateObject private var progressManager = ProgressManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progressManager)
        }
    }
}
