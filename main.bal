import ballerina/http;

// Weather API service
service /api on new http:Listener(8080) {
    
    // Get weather information for a city
    resource function get weather/[string cityName]() returns WeatherInfo|ErrorResponse|error {
        
        // Get geographic coordinates for the city
        GeographicLocation|error locationResult = getGeographicData(cityName);
        if locationResult is error {
            return {
                message: "Failed to find city: " + locationResult.message(),
                code: 404
            };
        }
        
        GeographicLocation location = locationResult;
        
        // Get weather data using coordinates
        WeatherResponse|error weatherResult = getWeatherData(location.lat, location.lon);
        if weatherResult is error {
            return {
                message: "Failed to fetch weather data: " + weatherResult.message(),
                code: 500
            };
        }
        
        WeatherResponse weatherData = weatherResult;
        
        // Transform and return weather information
        WeatherInfo weatherInfo = transformWeatherData(location, weatherData);
        return weatherInfo;
    }
    
    // Health check endpoint
    resource function get health() returns map<string> {
        return {
            "status": "UP",
            "service": "Weather Information API"
        };
    }
}