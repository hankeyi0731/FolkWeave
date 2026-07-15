//
//  FolkWeaveApp.swift
//  FolkWeave
//
//  Created by 白无常 on 2026/7/6.
//

import SwiftUI

@main
struct FolkWeaveApp: App {
    @State private var store = AppStore()
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(store)
        }
    }
}
