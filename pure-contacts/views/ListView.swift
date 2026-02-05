//
//  ListView.swift
//  pure-contacts
//
//  Created by Soren Inis Ngo on 04/02/2026.
//

import SwiftUI

struct ListView: View {
  var body: some View {
    NavigationStack {
      VStack {
        List(AddressBook.contacts, id: \.self) { contact in
          HStack(spacing: 16) {
            if let avatarName = contact["avatar"], UIImage(named: avatarName) != nil {
              Image(avatarName)
                .resizable()
                .scaledToFill()
                .frame(width: 75, height: 75)
            } else {
              Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.tint)
                .frame(width: 75, height: 75)
            }
            
            VStack(alignment: .leading) {
              Text("Name: "+contact["name"]!)
                .font(.custom("Roboto-Medium", size: 17))
                .lineLimit(1)
              Text("Phone: "+contact["phone"]!)
                .font(.custom("Roboto-Light", size: 17))
                .lineLimit(1)
              Text("Email: "+contact["email"]!)
                .font(.custom("Roboto-Light", size: 17))
                .lineLimit(1)
            }
          }
        }
      }
      .navigationTitle("PureContacts")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
    }
  }
}

struct ListView_Previews: PreviewProvider {
  static var previews: some View {
    ListView()
  }
}
