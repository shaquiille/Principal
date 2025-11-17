//
//  ContentView.swift
//  VisualizationApp
//
//  Main navigation view of the app
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var progressManager: ProgressManager
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            ExerciseListView()
                .tabItem {
                    Label("Exercices", systemImage: "brain.head.profile")
                }
                .tag(0)

            ProgressView()
                .tabItem {
                    Label("Progrès", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(1)

            SettingsView()
                .tabItem {
                    Label("Paramètres", systemImage: "gear")
                }
                .tag(2)
        }
        .accentColor(.purple)
    }
}

#Preview {
    ContentView()
        .environmentObject(ProgressManager())
}
