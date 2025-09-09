//
//  AnimatedSideMenu.swift
//  CustomAnimatedSideMenu
//
//  Created on 08/09/25.
//

import Foundation
import SwiftUI

// MARK: Generice SideMenu Bar

// A custom animated sidebar view that can  wrap any content, menu and background.
// It supports interactive drag gesture and customizable animation.

struct CustomAnimatedSideBar<Content: View, MenuView: View, Background: View>: View {
    //MARK: - Customization Option
    
    // Determine the main context rotates/Scales when the sidebar is opne.
    var rotateWhenExpand: Bool = true
    // When true, disable the interaction with the main content when the sidebar is open.
    var disblesInteraction: Bool = true
    // The fixed widht of the sidebar menu
    var sideMenuWidth: CGFloat = 200
    // The maximum corner radius applied to the main content when the sidebar is open
    var cornerRadius: CGFloat = 25
    // A binding that tracks whether the sidebar is shown
    @Binding var showMenu: Bool
    

    // Closure taht creates the main content view; provided safe area insets.
    @ViewBuilder var content: (UIEdgeInsets) -> Content
    // Closure that creates the sidebar menu view; provided safe area insets.
    @ViewBuilder var menuView: (UIEdgeInsets) -> MenuView
    //Closure that creates the backgorund view.
    @ViewBuilder var background: Background
    
    // MARK: - States and Gesture Variables
    
    // Gesture state to track whether the user is dragging
    @GestureState private var isDragging: Bool = false
    // Horizontal offset for amimating the sidebar.
    @State private var offsetX: CGFloat = 0
    // Store the last horizontal offset value
    @State private var lastOffsetX: CGFloat = 0
    // A progress value between 0 and 1 representing the sidebar expansion
    @State private var progress: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            // Retrive the overall container type
            let size = geometry.size
            // Get safe area inset form the current window
            let safeArea = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.keyWindow?.safeAreaInsets ?? .zero
            
            HStack(spacing: 0) {
                // MARK: Sidebar Menu View
                GeometryReader { _ in
                    // Render the sidebar menu using the provided closure.
                    menuView(safeArea)
                }
                .frame(width: sideMenuWidth)    // Sidebar has a fixed width
                .contentShape(Rectangle())      // Limit interactive area within the sidebar.
                
                // MARK: Main content view
                GeometryReader { _ in
                    // Render the main content using the provided closure.
                    content(safeArea)
                }
                .frame(width: size.width)   // Main content takes up the entier screen width.
                .overlay {
                    // If the interaction is disable and the sidebar is partially open,
                    // add a diming overlay that also lets the user tap to close.
                    if disblesInteraction && progress > 0 {
                        Rectangle()
                            .fill(Color.black.opacity(progress * 0.2))
                            .onTapGesture {
                                // Animate closing the sidebar
                                withAnimation(.snappy(duration: 0.3, extraBounce: 0)) {
                                    reset()
                                }
                            }
                    }
                }
                // Apply a mask with rounded corners that increase with sidebar progress.
                .mask {
                    RoundedRectangle(cornerRadius: progress * cornerRadius)
                }
                // Scale the main content slightly for a zoom-out effect when open
                .scaleEffect(rotateWhenExpand ? 1 - (progress * 0.1) : 1, anchor: .trailing)
                // Apply a 3D rotation effect to enhance the transition
                .rotation3DEffect(
                    .init(degrees: rotateWhenExpand ? (progress * -15) : 0),
                    axis: (x: 0.0, y: 1.0, z: 0.0)
                )
            }
            // The overall frame accomodates both sidebar and main content.
            .frame(width: size.width + sideMenuWidth, height: size.height)
            // Initially effect to hide the sidebar offscreen.
            .offset(x: -sideMenuWidth)
            // Apply the dynamic offset from the drag gesture or animations.
            .offset(x: offsetX)
            .contentShape(Rectangle())  // Ensure the entire area is tappable for gesture
            // Attach the custom drag gesture
            .simultaneousGesture(dragGesture)
        }
        // Set the custom background for the container.
        .background(background)
        // Extend the view to cover the safe area
        .ignoresSafeArea()
        // Listen for chnage in the showMenu binding to animate opening/closing
        .onChange(of: showMenu) { oldValue, newValue in
            withAnimation(.snappy(duration: 0.3, extraBounce: 0)) {
                if newValue {
                    // Animate to show the sidebar
                    showSidebar()
                } else {
                    // Animate to close the sidebar
                    reset()
                }
            }
        }
    }
    
    
    // MARK: - Drag Gesture
    
    // The gesture that enable dragging the sidebar open or close.
    var dragGesture: some Gesture {
        DragGesture(minimumDistance: 200)
        // Update the gesture state while dragging
            .updating($isDragging) { _, out, _ in
                out = true
            }
            .onChanged { value in
                // Use dispatchqueue to avoid conflicts with inner scroll view.
                DispatchQueue.main.asyncAfter(deadline: .now()) {
                    // Ensure the gesture state at appropriate location
                    guard value.startLocation.x < 10, isDragging else { return }
                    
                    // Compute the new horizontal effect and clamp it between 0 and sideMneuWIdth.
                    let translationX = isDragging ? max(min(value.translation.width + lastOffsetX, sideMenuWidth), 0) : 0
                    offsetX = translationX
                    calculateProgress()  //update progress based on the new offset.
                }
            }
            .onEnded { value in
                // Validate that the gesture stated from a valid state.
                guard value.startLocation.x < 10 else { return }
                
                withAnimation(.snappy(duration: 0.3, extraBounce: 0)) {
                    // Adjust the velocity to help determine final state
                    let velocityX = value.velocity.width / 8
                    let total = velocityX + offsetX
                    
                    // If dragged more that halfway, open the sidebar
                    if total > (sideMenuWidth * 0.5) {
                        showSidebar()
                    } else {
                        // Otherwise, close it
                        reset()
                    }
                }
            }
    }
    
    
    // MARK: - Helper Methods
    
    // Opens the sidebar by setting the offest to the full width.
    func showSidebar() {
        offsetX = sideMenuWidth
        lastOffsetX = offsetX
        showMenu = true
        calculateProgress()
    }
    
    // Close the sidebar by reseting the offset value
    func reset() {
        offsetX = 0
        lastOffsetX = 0
        showMenu = false
        calculateProgress()
    }
    
    // Update the progress (0 to 1) based on the current horizontal offset
    func calculateProgress() {
        progress = max(min(offsetX / sideMenuWidth, 1), 0)
    }
}
