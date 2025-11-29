//
//  ContentView.swift
//  DiscGolfApp
//
//  Created by Ryan Brady on 11/28/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var fetcher = PandaCollectionFetcher()
    @StateObject var dataModel = DataModel()
    
    var body: some View {
        TabView {
            
            DemoSizingView()
            .tabItem {
                Label("Home", systemImage: "person")
            }
            NavigationStack {
                GridView()
                    .environmentObject(dataModel)
            }
            .tabItem {
                Label("Discs", systemImage: "book")
            }
            GPSContentView()
                .tabItem {
                    Label("GPSv2", systemImage: "globe.americas")
                }
            
            DiscsEntryView()
                .tabItem {
                    Label("Story", systemImage: "figure.disc.sports.circle")
                }
            
        }
    
        
    }
}

#Preview {
    ContentView()
}
