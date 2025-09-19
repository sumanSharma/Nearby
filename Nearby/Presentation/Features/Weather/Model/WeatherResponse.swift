//
//  WeatherResponse.swift
//  Nearby
//
//  Created by Suman Gandhi on 06/09/25.
//

struct WeatherResponse: Decodable {
    let temperature: Double
    let feelsLike: Double
    let humidity: Int?
    let windSpeed: Double?
    let condition: String
    let city: String

    init(
        temperature: Double,
        feelsLike: Double,
        humidity: Int?,
        windSpeed: Double?,
        condition: String,
        city: String
    ) {
        self.temperature = temperature
        self.feelsLike = feelsLike
        self.humidity = humidity
        self.windSpeed = windSpeed
        self.condition = condition
        self.city = city
    }

    enum CodingKeys: String, CodingKey {
        case currentWeather = "current_weather"
    }

    enum CurrentWeatherKeys: String, CodingKey {
        case temperature
        case windSpeed = "windspeed"
        case feelsLike = "feels_like"
        case humidity
        case weatherCode = "weathercode"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let current = try container.nestedContainer(keyedBy: CurrentWeatherKeys.self, forKey: .currentWeather)

        temperature = try current.decode(Double.self, forKey: .temperature)
        feelsLike = try current.decodeIfPresent(Double.self, forKey: .feelsLike) ?? temperature
        windSpeed = try current.decodeIfPresent(Double.self, forKey: .windSpeed)
        humidity = try current.decodeIfPresent(Int.self, forKey: .humidity)

        let code = try current.decodeIfPresent(Int.self, forKey: .weatherCode) ?? -1
        condition = WeatherResponse.mapWeatherCode(code)

        city = ""
    }

    static func mapWeatherCode(_ code: Int) -> String {
        switch code {
        case 0: return Constants.weatherCodeMessage.clearCode
        case 1, 2, 3: return Constants.weatherCodeMessage.partyCode
        case 45, 48: return Constants.weatherCodeMessage.fogCode
        case 51, 53, 55: return Constants.weatherCodeMessage.drizzleCode
        case 61, 63, 65: return Constants.weatherCodeMessage.rainCode
        case 71, 73, 75: return Constants.weatherCodeMessage.snowCode
        case 95, 96, 99: return Constants.weatherCodeMessage.thunderstormCode
        default: return Constants.weatherCodeMessage.unknownCode
        }
    }
}
