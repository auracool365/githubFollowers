//
//  Date+Ext.swift
//  GHFollowers
//
//  Created by Cornelius Ohiani Mamman on 10/3/24.
//

import Foundation

extension Date {
    
    // Convert back to String from Date. Old Syntax
    /*var convertToMonthAndYearFormat: String {
        let dateFormatter             = DateFormatter()
        dateFormatter.dateFormat      = "MMM. yyyy" // Use MMMM for the full month name
        return dateFormatter.string(from: self)
    }*/
    
    var convertToMonthAndYearFormat: String {
        return formatted(.dateTime.month().year()) // Can be modified formatted(.dateTime.month(.twoDigits).year(.defaultDigits)) etc
    }
    
}
