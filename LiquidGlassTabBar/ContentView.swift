//
//  ContentView.swift
//  SwiftUIComponents
//
//  Created by Etienne Martin on 2026-03-27.
//

import SwiftUI

enum Components {
  case tabbar
}

struct ContentView: View {
  @State var selection: Int = 0
  
  var body: some View {
    //    soccerView
    TabView {
      Tab("Received", systemImage: "tray.and.arrow.down.fill") {
        glassView
          .ignoresSafeArea()
      }
      .badge(2)
      
      Tab("Sent", systemImage: "tray.and.arrow.up.fill") {
        Text("Send!")
      }
      
      Tab("Account", systemImage: "person.crop.circle.fill") {
        Text("Account")
      }
      .badge("!")
    }
  }
  
  // Glass Tabbar
  var glassView: some View {
    
    ZStack {
      Image("wallpaper1")
        .resizable()
      
      VStack {
        Spacer()
        
        GlassSegmentedControl(
          items: [
            GlassSegmentedControlItem(title: "Home", icon: Image(systemName: "house.fill")),
            GlassSegmentedControlItem(title: "Profile", icon: Image(systemName: "person.crop.circle")),
            GlassSegmentedControlItem(title: "Settings", icon: Image(systemName: "gear")),
            GlassSegmentedControlRenderer(content: {
              Image(systemName: "brain.filled.head.profile")
            })
          ],
          selection: $selection,
          glass: .regular
        )
        .padding()
        
        GlassSegmentedControl(
          items: [
            GlassSegmentedControlItem(title: "Home", icon: Image(systemName: "house.fill")),
            GlassSegmentedControlItem(title: "Profile", icon: Image(systemName: "person.crop.circle")),
            GlassSegmentedControlItem(title: "Settings", icon: Image(systemName: "gear")),
            GlassSegmentedControlRenderer(content: {
              Image(systemName: "brain.filled.head.profile")
            })
          ],
          selection: $selection,
          glass: .clear
        )
        .padding()
        
        GlassSegmentedControl(
          items: [
            GlassSegmentedControlItem(title: "Home", icon: Image(systemName: "house.fill")),
            GlassSegmentedControlItem(title: "Profile", icon: Image(systemName: "person.crop.circle")),
            GlassSegmentedControlItem(title: "Settings", icon: Image(systemName: "gear")),
            GlassSegmentedControlRenderer(content: {
              Image(systemName: "brain.filled.head.profile")
            })
          ],
          selection: $selection,
          glass: .regular.tint(.white)
        )
        .padding()
        
        GlassSegmentedControl(
          items: [
            GlassSegmentedControlItem(title: "Home", icon: Image(systemName: "house.fill")),
            GlassSegmentedControlItem(title: "Profile", icon: Image(systemName: "person.crop.circle")),
            GlassSegmentedControlItem(title: "Settings", icon: Image(systemName: "gear")),
            GlassSegmentedControlRenderer(content: {
              Image(systemName: "brain.filled.head.profile")
            })
          ],
          selection: $selection,
          glass: .regular
        )
        .background(.white)
        .padding()
      
        Spacer()
      }
    }
    .background(.black)
  }
}
