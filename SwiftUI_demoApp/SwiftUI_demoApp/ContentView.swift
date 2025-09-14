//
//  ContentView.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 07/08/23.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var contentVM: ContentViewModel
    @State private var mainToggle = false
    @State private var dataFetched = false
    var body: some View {
        if  !contentVM.userName.isEmpty {
            NavigationView {
                VStack(alignment: .center) {
                    Image("costa-rica")
                        .resizable()
                        .cornerRadius(25.0)
                        .frame(minHeight: 200.0,maxHeight: 400.0)
                        .clipShape(Circle())
                    setupHeaderView()
//                    HeaderView(switchValue: $mainToggle, contentVM: contentVM)
                    if dataFetched {
                        CountryView(countryData: contentVM.contentData, switchValue: mainToggle)
                    } else {
                        CountryView(countryData: [], switchValue: mainToggle)
                    }
                    Spacer()
                }.padding(1.0)
                    .navigationTitle(contentVM.userName)
            }.padding(1.0)
                .onAppear(perform: {
                    contentVM.getCountryData { success in
                        if success {
                            self.dataFetched = true
                        }
                    }
                })
        } else {
            Text("No Data")
        }
    }
    
    @ViewBuilder func setupHeaderView() -> some View {
        if !contentVM.userName.isEmpty {
            VStack(alignment: .center,spacing: 5.0) {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundColor(.accentColor)
                Text("Countries")
                Toggle(isOn: $mainToggle) {
                    Text(!self.mainToggle ? "Country List View" : "Country Grid View")
                }.frame(width: 300.0, height: 50.0, alignment: .center)
                
            }.padding(.all)
        }
    }
}

struct HeaderView: View {
    @Binding var switchValue: Bool
    @ObservedObject var contentVM: ContentViewModel
        var body: some View {
            if !contentVM.userName.isEmpty {
            VStack(alignment: .center,spacing: 5.0) {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundColor(.accentColor)
                Text("Countries")
                Toggle(isOn: $switchValue) {
                    Text(!self.switchValue ? "Country List View" : "Country Grid View")
                }.frame(width: 300.0, height: 50.0, alignment: .center)
                
            }.padding(.all)
        }
    }
}



struct CountryView: View {
    var countryData: [String]?
    var switchValue = true
    var body: some View {
        if !switchValue {
            CountryListView(data: countryData)
        } else {
            CountryGridView(data: countryData)
        }
    }
}

struct CountryListView: View {
    var data : [String]?
    init(data: [String]?) {
        // Set selected (onTapped) background color of cell.
        self.data = data
        let color = UIView()
        color.backgroundColor = UIColor.red
        UITableViewCell.appearance().selectedBackgroundView = color
    }
    var body: some View {
        if data?.count ?? 0 > 0 {
            List(data ?? [], id: \.self) { string in
                CountryCell(countryName: string)
                    .listRowBackground(Color.white)
                    .listRowSeparatorTint(.gray, edges: .all)
            }.listStyle(.plain)
                .padding(.all, 1.0)
                .scrollIndicators(.never)
        } else {
            HStack(spacing: 15) {
                ProgressView()
                Text("Loading…")
            }
        }
    }
}

struct CountryGridView: View {
    var data : [String]?
    let columns = [
        GridItem(.flexible(), spacing: 5.0, alignment: .center),
        GridItem(.flexible(), spacing: 5.0, alignment: .center),
        GridItem(.flexible(), spacing: 5.0, alignment: .center),
        GridItem(.flexible(), spacing: 5.0, alignment: .center),
        GridItem(.flexible(), spacing: 5.0, alignment: .center)
    ]
    var body: some View {
        if data?.count ?? 0 > 0 {
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(data ?? [], id: \.self) { item in
                        NavigationLink(destination: CountryDetailView(countryName: item)) {
                            Text(item)
                        }
                    }
                }
            }
        } else {
            HStack(spacing: 15) {
                ProgressView()
                Text("Loading…")
            }
            
        }
    }
}

struct CountryCell: View {
    let countryName: String
    var body: some View {
        HStack {
            Image("costa-rica").resizable()
                .frame(width: 100,height: 100, alignment: .center)
                .cornerRadius(20.0)
            Text("\(countryName)")
        }
        .background {
            NavigationLink(destination: CountryDetailView(countryName: countryName)) {
                EmptyView()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView(contentVM: ContentViewModel())
    }
}
