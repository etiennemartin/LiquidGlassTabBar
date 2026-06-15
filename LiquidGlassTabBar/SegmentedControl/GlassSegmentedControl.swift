//
//  DraggableView.swift
//  SwiftUIComponents
//
//  Created by Etienne Martin on 2026-03-31.
//

import SwiftUI

/// Generic type enabling rendering behaviour for Glass Segmented Control
protocol GlassSegmentedControlRenderable {
  associatedtype AssocType: View
  var view: AssocType { get }
}

// Default item that renders an icon on top of text
struct GlassSegmentedControlItem: GlassSegmentedControlRenderable {
  var title: String
  var icon: Image
  var view: some View {
    VStack {
      icon
      Text(title)
    }
  }
}

// Custom Rendering Item
struct GlassSegmentedControlRenderer<Content>: GlassSegmentedControlRenderable where Content : View {
  var content: () -> Content
  var view: some View {
    content()
  }
}
  
// MARK: - GlassSegmentedControl

struct GlassSegmentedControl: View {
  // Constants
  private static let borderColor: Color = .gray.opacity(0.5)
  private static let borderThickness: CGFloat = 1.0
  private static let defaultCornerRadius: CGFloat = 8.0
  
  // State
  private let cornerRadius: CGFloat
  @State private var offset = CGSize.zero
  @State private var previousOffset = CGSize.zero
  @State private var viewSize = CGSize.zero
  @Binding var selection: Int
  private var items: [any GlassSegmentedControlRenderable]
  private var glass: Glass
  
  /// Constructor
  init(
    items: [any GlassSegmentedControlRenderable],
    selection: Binding<Int>,
    cornerRadius: CGFloat = Self.defaultCornerRadius,
    glass: Glass = .clear) {
    self.items = items
    self._selection = selection
    self.glass = glass
    self.cornerRadius = cornerRadius
  }
  
  var body: some View {
    ZStack(alignment: .leading) {
      // Gripper
      gripperView
      
      // Items
      HStack(spacing: 0) {
        ForEach (items.indices, id: \.self) { idx in
          AnyView(items[idx].view)
            .padding(.vertical, 4)
            .frame(maxWidth: .infinity)
            .onTapGesture {
              calculateSnapOffset(idx)
            }
            // Drag requires to be on the items, not to interfere with
            // the tap gesture.
            .gesture (
              DragGesture(minimumDistance: 0)
                .onChanged { gesture in
                  offset = previousOffset + gesture.translation
                }
                .onEnded { gesture in
                  calculateSnapOffset()
                }
            )
            .contentShape(Rectangle()) // Hack to make the entire view visible.
        }
      }
      .frame(maxWidth: .infinity)
    }
    .onGeometryChange(for: CGSize.self) { proxy in
      proxy.size
    } action: { newValue in
      // Store the size of the view to calculate the gripper size
      viewSize = newValue
    }
    .padding(4)
    .glassEffect(glass, in: RoundedRectangle(cornerRadius: cornerRadius))
  }
  
  private var gripperView: some View {
    RoundedRectangle(cornerRadius: cornerRadius)
      .glassEffect(glass.interactive(),
                   in: RoundedRectangle(cornerRadius: cornerRadius))
      .frame(
        width: CGFloat(viewSize.width) / CGFloat(items.count),
        height: viewSize.height)
      .offset(x: offset.width)
  }
  
  private func calculateSnapOffset(_ idx: Int? = nil) {
    let itemSize = CGFloat(viewSize.width) / CGFloat(items.count)
    
    var newSelection = selection
    if let idx {
      newSelection = idx
    } else {
      // Based off the center
      newSelection = Int(offset.width + itemSize / 2) / Int(itemSize)
    }
    selection = min(max(0, newSelection), items.count - 1)
    
    // Snap
    withAnimation(.easeInOut(duration: 0.2)) {
      offset = CGSize(width: itemSize * CGFloat(selection), height: 0)
      previousOffset = offset
    }
  }
}
