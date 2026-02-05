//
//  ContentView.swift
//  pure-contacts
//
//  Created by Soren Inis Ngo on 04/02/2026.
//

import SwiftUI

struct MainTabView: View {
  var body: some View {
    TabView {
      ListView()
        .tabItem {
          Label("List View", systemImage: "list.bullet.rectangle.fill")
        }
      
      CardView()
        .tabItem {
          Label("Card View", systemImage: "rectangle.portrait.on.rectangle.portrait.angled.fill")
        }
    }
  }
}

struct ContentView_Previews: PreviewProvider {
  static var previews: some View {
    MainTabView()
  }
}
