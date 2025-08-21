import ballerina/http;

// HTTP clients for OpenWeatherMap APIs
final http:Client geoClient = check new ("http://api.openweathermap.org");
final http:Client weatherClient = check new ("https://api.openweathermap.org");