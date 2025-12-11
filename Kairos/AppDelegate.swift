//
//  AppDelegate.swift
//  Kairos
//
//  Created by Raga Mamidipaka on 12/11/25.
//
import SwiftUI
import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    // Hold a strong reference to the controller to keep it alive
    var notchController: NotchController?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Manually initialize the controller (and thus the Window) when the app launches
        notchController = NotchController()
        
        // Start the logic immediately
        notchController?.start()
    }
    
    func applicationWillTerminate(_ notification: Notification) {
        // Clean up if necessary
    }
}

