//
//  UsersView.swift
//  RandomUsers
//
//  Created by Adrian Aguirre on 06/01/26.
//

import SwiftUI

struct UsersView: View {
    @StateObject var userData = UserData()
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Users count: \(userData.users.count)")
                
                List(userData.users) { user in
                    Text(user.fullName)
                }
            }
            .navigationTitle("Random Users")
        }
    }
}

struct UsersView_Previews: PreviewProvider {
    static var previews: some View {
        UsersView()
    }
}
