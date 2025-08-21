import ballerina/http;

// Function to get geographic coordinates for a city
function getGeographicData(string cityName) returns GeographicLocation|error {
    string geoPath = string `/geo/1.0/direct?q=${cityName}&limit=1&appid=${openWeatherApiKey}`;
    http:Response response = check geoClient->get(path = geoPath);
    
    json responseJson = check response.getJsonPayload();
    GeographicLocation[] locations = check responseJson.cloneWithType();
    
    if locations.length() == 0 {
        return error("City not found");
    }
    
    return locations[0];
}

// Function to get weather data using coordinates
function getWeatherData(decimal latitude, decimal longitude) returns WeatherResponse|error {
    string weatherPath = string `/data/2.5/weather?lat=${latitude}&lon=${longitude}&appid=${openWeatherApiKey}`;
    http:Response response = check weatherClient->get(path = weatherPath);
    
    json responseJson = check response.getJsonPayload();
    WeatherResponse weatherData = check responseJson.cloneWithType();
    
    return weatherData;
}

// Function to transform weather data to user-friendly format
function transformWeatherData(GeographicLocation location, WeatherResponse weatherData) returns WeatherInfo {
    WeatherCondition primaryWeather = weatherData.weather[0];
    
    return {
        cityName: location.name,
        country: location.country,
        latitude: location.lat,
        longitude: location.lon,
        description: primaryWeather.description,
        temperature: weatherData.main.temp,
        feelsLike: weatherData.main.feels_like,
        tempMin: weatherData.main.temp_min,
        tempMax: weatherData.main.temp_max,
        humidity: weatherData.main.humidity,
        pressure: weatherData.main.pressure,
        windSpeed: weatherData.wind?.speed,
        windDirection: weatherData.wind?.deg,
        cloudiness: weatherData.clouds?.all,
        weatherMain: primaryWeather.main
    };
}