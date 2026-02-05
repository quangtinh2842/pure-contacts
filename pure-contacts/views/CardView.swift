//
//  CardView.swift
//  pure-contacts
//
//  Created by Soren Inis Ngo on 04/02/2026.
//

import SwiftUI

struct CardView: View {
  let columns = [
    GridItem(.flexible(), spacing: 16),
    GridItem(.flexible(), spacing: 16)
  ]
  
  var body: some View {
    NavigationStack {
      ScrollView {
        LazyVGrid(columns: columns, spacing: 16) {
          ForEach(AddressBook.contacts, id: \.self) { contact in
            VStack(spacing: 0) {
              if let avatarName = contact["avatar"], UIImage(named: avatarName) != nil {
                Image(avatarName)
                  .resizable()
                  .scaledToFill()
                  .frame(height: 100)
                  .clipped()
              } else {
                Image(systemName: "person.crop.circle.fill")
                  .resizable()
                  .scaledToFit()
                  .foregroundStyle(.tint)
                  .frame(height: 100)
              }
              
              VStack(alignment: .leading) {
                Text("Name: "+contact["name"]!)
                  .font(.custom("Roboto-Medium", size: 13))
                  .lineLimit(1)
                Text("Phone: "+contact["phone"]!)
                  .font(.custom("Roboto-Light", size: 13))
                  .lineLimit(1)
                Text("Email: "+contact["email"]!)
                  .font(.custom("Roboto-Light", size: 13))
                  .lineLimit(1)
              }
              .padding(.vertical, 8)
              .padding(.horizontal, 8)
            }
            .background(Color(.secondarySystemBackground))
            .cornerRadius(8)
            .shadow(color: Color.black.opacity(0.2), radius: 5, x: 2, y: 2)
          }
        }
        .padding()
      }
      .navigationTitle("PureContacts")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
    }
  }
}

struct CardView_Previews: PreviewProvider {
  static var previews: some View {
    CardView()
  }
}
