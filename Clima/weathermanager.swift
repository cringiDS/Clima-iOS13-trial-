//
//  weathermanager.swift
//  Clima
//
//  Created by kanu priya on 22/02/26.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import Foundation

struct weathermanager {
    let weatherurl = "https://api.openweathermap.org/data/2.5/weather?appid=2dadc91ade8bbb09cc6914138fd6e4f0&units=metric"
    
    func fetchweather(cityName: String){
        let urlstring = "\(weatherurl)&q = \(cityName)"
    }
}
