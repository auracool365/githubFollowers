//
//  String+Ext.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/3/24.
//

import Foundation

// I already have a date object configuration (decoder.dateDecodingStrategy = .iso8601) in network manager. So This extension is not used anywhere in
// in this project, It is kept for future reference.

extension String {
    
    // Convert first from String to Date. Using a computed property, a function can also be used
    var convertToDate: Date? {
        let dateFormatter         = DateFormatter()
        dateFormatter.dateFormat  = "YYYY-MM-dd'T'HH:mm:ssZ"
        dateFormatter.locale      = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone    = .current
        
        return dateFormatter.date(from: self)
    }
    
    // Display format
    func convertToDisplayFormat() -> String {
        guard let date = self.convertToDate else {
            return "N/A"
        }
        
        return date.convertToMonthAndYearFormat
    }
}
