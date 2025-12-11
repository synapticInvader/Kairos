//
//  NotchController.swift
//  Kairos
//
//  Created by Raga Mamidipaka on 12/11/25.
//
import SwiftUI
import AppKit
import DynamicNotchKit

@MainActor
final class NotchController: ObservableObject {
    // Generics set to AnyView/EmptyView to handle strict typing
    let notch: DynamicNotch<AnyView, EmptyView, EmptyView>
    
    // Track hover state internally
    private var isHoveringNotch = false
    
    init() {
        // "Manual NSWindow creation": Initializing DynamicNotch creates the
        // underlying NSPanel/NSWindow and attaches this SwiftUI content to it.
        self.notch = DynamicNotch(
            style: .notch
        ) {
            // Expanded Content: Clean frame with fixed width
            // This references the view defined in ContentView.swift
            AnyView(
                ContentView()
            )
        } compactLeading: {
            EmptyView()
        } compactTrailing: {
            EmptyView()
        }
    }
    
    func start() {
        Task {
            // Start the hover detection loop
            // We do NOT call compact() here to prevent the window from appearing on launch.
            while !Task.isCancelled {
                checkHover()
                try? await Task.sleep(nanoseconds: 100_000_000) // Poll every 0.1s
            }
        }
    }
    
    private func checkHover() {
        guard let screen = NSScreen.main else { return }
        let mouseLoc = NSEvent.mouseLocation
        
        // 1. Calculate Physical Notch Dimensions
        let safeTop = screen.safeAreaInsets.top
        let notchHeight = safeTop > 0 ? safeTop : 32
        
        var notchWidth: CGFloat = 200
        if let left = screen.auxiliaryTopLeftArea?.width,
           let right = screen.auxiliaryTopRightArea?.width {
            notchWidth = screen.frame.width - left - right
        }
        
        // 2. Create a "Trigger Zone" at the top center of the screen
        let screenFrame = screen.frame
        let x = screenFrame.midX - (notchWidth / 2)
        let y = screenFrame.maxY - notchHeight
        
        // Add buffer (+10 height) so it's easier to hit the target
        let triggerRect = NSRect(x: x, y: y - 10, width: notchWidth, height: notchHeight + 10)
        
        let isInside = triggerRect.contains(mouseLoc)
        
        // 3. Logic: Hidden <-> Expanded
        if isInside && !isHoveringNotch {
            isHoveringNotch = true
            // Show the notch (Create/Show Window)
            Task { await notch.expand() }
            
        } else if !isInside && isHoveringNotch {
            isHoveringNotch = false
            // Hide the notch completely (Hide/Destroy Window)
            Task { await notch.hide() }
        }
    }
}


