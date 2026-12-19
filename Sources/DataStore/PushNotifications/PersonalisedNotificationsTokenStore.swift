//
//  File.swift
//  DataStore
//
//  Created by Harikant Jammi on 13/12/26.
//

import Foundation

public class PersonalisedNotificationsTokenStore {
    private let appwrite = Appwrite.shared
    private let functionId = "6b0b7887003e6644a628"
    
    public struct PreferencesBody: Codable {
        public let latitude: Double
        public let longitude: Double
        public let tz: String
        public let preferences: [PreferenceItem]
        
        public struct PreferenceItem: Codable {
            public let key: String
            public let value: Bool
            
            public init(key: String, value: Bool) {
                self.key = key
                self.value = value
            }
        }
        
        public init(latitude: Double, longitude: Double, tz: String, preferences: [PreferenceItem]) {
            self.latitude = latitude
            self.longitude = longitude
            self.tz = tz
            self.preferences = preferences
        }
    }
    
    public init() {}
    
    public func getPersonalisedPreferences(user: String) async throws -> [PreferencesBody.PreferenceItem] {
        return try await appwrite.executeFunction(functionId,
                                                  path: "/\(user)/personalised-notifications")
    }
    
    public func upsertPersonalisedPreferences(user: String,
                                              body: PreferencesBody) async throws -> [PreferencesBody.PreferenceItem] {
        return try await appwrite.executePOSTFunction(functionId,
                                                      path: "/\(user)/personalised-notifications",
                                                      body: body)
    }
}
