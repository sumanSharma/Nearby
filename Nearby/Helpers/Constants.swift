//
//  Constants.swift
//  Nearby
//
//  Created by Suman Gandhi on 31/08/25.
//

import Foundation

struct Constants {
    struct ErrorMessages {
        static let geocodingFailed = "Failed to fetch city name."
        static let weatherFetchFailed = "Unable to fetch weather data."
        static let noSuggestions = "No suggestions available."
        static let unknownError = "Something went wrong. Please try again."
        
        // Auth error messages
        static let emailPasswordEmptyError = "Email and password cannot be empty."
        static let passwordMismatchError = "Passwords do not match"
        static let userExistsError = "User already exists"
        static let invalidCredentialsError = "Invalid email or password"
    }
    
    struct GeneralMessage{
        static let logoutConfirmation = "Are you sure you want to logout?"
        static let cancel = "Cancel"
        static let logout = "Logout"
        static let veneuTitle = "Venues"
        static let weatherTitle = "Weather"
        static let mapTitle = "Map"
        static let signInTitle = "Sign in to NearBy"
        static let email = "Email"
        static let password = "Password"
        static let confimrPassword = "Confirm Password"
        static let signInButtonTitle = "Sign In"
        static let dontHaveAccount = "Don't have an account?"
        static let signUpButtonTitle = "Sign Up"
        static let accountCreatedSuccessfully = "Account created successfully. Please sign in."
        static let enterCity = "Enter City"
    }
    
    struct weatherCodeMessage{
        static let thunderstormCode = "storm"
        static let drizzleCode = "drizzle"
        static let rainCode = "rain"
        static let snowCode = "snow"
        static let clearCode = "clear"
        static let partyCode = "partly Cloudy"
        static let cloudsCode = "cloud"
        static let fewCloudsCode = "Few Clouds"
        static let overcastCode = "overcast"
        static let mistCode = "mist"
        static let smokeCode = "Smoke"
        static let hazeCode = "haze"
        static let dustCode = "dust"
        static let fogCode = "fog"
        static let sandCode = "sand"
        static let squallCode = "squall"
        static let tornadoCode = "tornado"
        static let tornadoWarningCode = "Tornado Warning"
        static let severeTornadoCode = "Severe Tornado"
        static let tornadoWarningWarningCode = "Tornado Warning Warning"
        static let severeTornadoWarningCode = "Severe Tornado Warning"
        static let severeTornadoWarningWarningCode = "Severe Tornado Warning Warning"
        static let unknownCode = "Unknown"
    }
}

