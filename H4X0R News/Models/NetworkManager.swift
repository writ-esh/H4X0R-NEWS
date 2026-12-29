//
//  NetworkManager.swift
//  H4X0R News
//
//  Created by Writ on 29/12/26.
//

import Foundation
import Combine

@Observable class NetworkManager
//means it can actually start to broadcast one or many of
//its properties to any interested parties
{
    var posts = [Post]()
    func fetchData()
    {
        if let url = URL(string: "http://hn.algolia.com/api/v1/search?tags=front_page")
        {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { data, response, error in
                if error == nil
                {
                    let decoder = JSONDecoder()
                    if let safeData = data      //optional binding
                    {
                        do
                        {
                            let results = try decoder.decode(Results.self, from: safeData)
                            DispatchQueue.main.async
                            {
                                self.posts = results.hits
                            }//end of DispatchQueue
                        }
                        catch
                        {
                            print(error)
                        }//end of Catch
                        
                    }
                }
            }//end of trailing closure
            task.resume()
        }
    }//end of func
}//end of class
