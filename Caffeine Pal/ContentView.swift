//
//  ContentView.swift
//  Caffeine Pal
//
//  Created by Jordan Morgan on 1/23/24.
//

import SwiftUI
    
struct ContentView: View {
    @Environment(PurchaseOperations.self) private var storefront: PurchaseOperations
    @State private var showDebugInfo = false
    @State private var debugMessage = ""
    
    var body: some View {
        TabView {
            IntakeView()
                .tabItem {
                    TabIconView(symbolName: "chart.line.uptrend.xyaxis", text: "Intake")
                }
            RecipesView()
                .tabItem {
                    TabIconView(symbolName: "cup.and.saucer", text: "Coffee")
                }
            AppSettingsView()
                .tabItem {
                    TabIconView(symbolName: "gear", text: "Settings")
                }
        }
        .alert("Debug Info", isPresented: $showDebugInfo) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(debugMessage)
        }
        .onChange(of: storefront.showDebugInfo) { _, newValue in
            print("ContentView onChange triggered: showDebugInfo = \(newValue)")
            showDebugInfo = newValue
            if newValue {
                debugMessage = storefront.debugMessage
                print("Updated debugMessage: \(debugMessage)")
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(CaffeineStore())
        .environment(PurchaseOperations())
}
