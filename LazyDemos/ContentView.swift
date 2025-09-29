//
//  ContentView.swift
//  LazyDemos
//
//  Created by Jeff Gutierrez on 9/29/25.
//

import SwiftUI

struct ContentView: View {
    @State private var columns = [
        GridItem(.flexible(maximum: 100)),
        GridItem(.flexible(maximum: 500))
    ]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns) {
                ForEach(0..<1000){
                    i in
                    let _ = print("Dang \(i)")
                    RedAndCyanView()
                }
            }
        }
        .padding()
    }
}

struct RedAndCyanView: View {
    var body: some View {
        ZStack{
            
            Color(.red)
            Rectangle()
                .fill(.cyan)
                .frame(width: 100, height: 100)
        }
    }
}
struct ContectView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
