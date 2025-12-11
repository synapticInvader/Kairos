//
//  KairosApp.swift
//  Kairos
//
//  Created by Raga Mamidipaka on 12/11/25.
//

import SwiftUI

@main
struct KairosApp: App {
    // Connect the AppDelegate to the SwiftUI lifecycle
        @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
        
        var body: some Scene {
            // Defines this as a Menu Bar application
            MenuBarExtra("Kairos", systemImage: "sensor.tag.radiowaves.forward.fill") {
                Button("Quit Kairos") {
                    NSApplication.shared.terminate(nil)
                }
                .keyboardShortcut("q")
            }
            // No WindowGroup needed here. Windows are managed manually in AppDelegate/Controller.
        }
}
