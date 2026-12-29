//
//  PostData.swift
//  H4X0R News
//
//  Created by Writ on 29/12/26.
//

import Foundation

struct Results: Decodable
//struct conforms to Decodable protocol so that we can actually use the JSON Decoder to
//decode our JSON data into a Results struct, and the Results struct will only have one property called hits
{
    let hits: [Post]
}//end of struct

struct Post: Decodable, Identifiable
{
    var id: String
    {
        return objectID
    }//end of computed Property
    
    let objectID: String
    let points: Int
    let title: String
    let url: String?
}//end of struct
