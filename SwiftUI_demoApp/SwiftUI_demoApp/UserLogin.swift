//
//  UserLogin.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 19/08/23.
//

import SwiftUI

struct UserLogin: View {
    @ObservedObject var vm = ContentViewModel()
    @State var userName: String = ""
    @State var navigateToContent: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Hello \(vm.userName)")
                TextField("Enter Name", text: $userName)
                Button("Setup", action: printName)
            }.padding(.all)
                .navigationDestination(isPresented: $navigateToContent) {
                    ContentView(contentVM: vm)
                }
                .onAppear {
                    vm.clearData()
                }
        }
    }
    
    private func printName() {
        vm.setupUserInfo(name: self.userName)
        self.navigateToContent = true
        self.userName = ""
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to:nil, from:nil, for:nil)
    }
}

struct UserLogin_Previews: PreviewProvider {
    static var previews: some View {
        UserLogin()
    }
}
