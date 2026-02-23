//
//  WeatherManager.swift
//  Clima
//
//  Created by kanu priya on 22/02/26.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import Foundation

struct WeatherManager {
    let weatherurl = "https://api.openweathermap.org/data/2.5/weather?appid=2dadc91ade8bbb09cc6914138fd6e4f0&units=metric"
    
    func fetchweather(cityName: String){
        let urlstring = "\(weatherurl)&q=\(cityName)"
        print(urlstring)
        performRequest(urlString = urlstring)
    }
    //step1: creating the url
    func performRequest (urlString: String){
        if let url = URL(string: urlString){
            
            //step 2: create a url Session
            let session = URLSession(configuration: .default)
            
            //stpe 3: giving session a task
            let task = session.dataTask(with: url, completionHandler: <#T##(Data?, URLResponse?, (any Error)?) -> Void#>)
            
            //step 4: starting the task
            task.resume()
        }
    }
}
