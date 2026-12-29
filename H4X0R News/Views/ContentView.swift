//
//  ContentView.swift
//  H4X0R News
//
//  Created by Writ on 28/12/26.
//

import SwiftUI

struct ContentView: View {
    
    var networkManager = NetworkManager()
    
    var body: some View {
        NavigationView {
            List(networkManager.posts) { post in
                NavigationLink(destination: DetailView(url: post.url)) {
                    HStack{
                        Text("\(post.points)") //String Interpolation. Type casting could also be used.
                        Text(post.title)
                    }
                }
                
            }
            .navigationTitle("H4XOR NEWS")
            //reading the closure: for every single post in the posts[] array,
            //each of the post items will be used to create new Text() object,
            //and the text view is going to be populated using each post's title property.
            
        }//end of navigationView
        .onAppear {
            self.networkManager.fetchData()
        }
    }//end of computed property
}//end of struct

#Preview {
    ContentView()
}

//array of items
//let posts = [
//    Post(id: "1", title: "Hello"),
//    Post(id: "2", title: "Hola"),
//    Post(id: "3", title: "Bonjour")
//]
