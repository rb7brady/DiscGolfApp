//
//  DiscGolfAppApp.swift
//  DiscGolfApp
//
//  Created by Ryan Brady on 11/28/25.
//

import SwiftUI

@main
struct DiscGolfAppApp: App {
    @StateObject private var fetcher = PandaCollectionFetcher()
    @StateObject var dataModel = DataModel()
//    var body: some Scene {
//        WindowGroup {
//            NavigationStack {
//                MemeCreator().environmentObject(fetcher)
//            }
//        }
//    }
    
//    var body: some Scene {
//        WindowGroup {
//            NavigationStack{
//                GridView()
//            }
//            .environmentObject(dataModel)
//            .navigationViewStyle(.stack)
//        }
//    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }

}
