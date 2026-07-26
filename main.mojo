# Project 17: Weather CLI (API) in Mojo
# Demonstrates HTTP requests, JSON parsing, and robust error handling.

from std.python import Python, PythonObject

def get_input(prompt: String) raises -> String:
    var builtins = Python.import_module("builtins")
    return String(py=builtins.input(prompt))

def fetch_weather(city: String) raises:
    var urllib_request = Python.import_module("urllib.request")
    var urllib_parse = Python.import_module("urllib.parse")
    var urllib_error = Python.import_module("urllib.error")
    var json = Python.import_module("json")
    
    # URL encode the city name
    var encoded_city = String(py=urllib_parse.quote(city))
    var url = "http://wttr.in/" + encoded_city + "?format=j1"
    
    print("\nFetching weather data for '" + city + "'...")
    
    try:
        # Create headers dict
        var headers = Python.dict()
        headers["User-Agent"] = "MojoWeatherCLI/1.0"
        
        var req = urllib_request.Request(url, headers=headers)
        var response = urllib_request.urlopen(req, timeout=10)
        var response_bytes = response.read()
        response.close()
        
        var response_str = String(py=response_bytes.decode("utf-8"))
        var data = json.loads(response_str)
        
        # Parse current conditions
        var current = data["current_condition"][0]
        var temp_c = String(py=current["temp_C"])
        var temp_f = String(py=current["temp_F"])
        var feels_c = String(py=current["feelsLikeC"])
        var feels_f = String(py=current["feelsLikeF"])
        var humidity = String(py=current["humidity"])
        var wind_speed = String(py=current["windspeedKmph"])
        var weather_desc = String(py=current["weatherDesc"][0]["value"])
        
        # Parse location metadata
        var nearest_area = data["nearest_area"][0]
        var area_name = String(py=nearest_area["areaName"][0]["value"])
        var country = String(py=nearest_area["country"][0]["value"])
        var region = String(py=nearest_area["region"][0]["value"])
        
        print("\n================ Weather Report ================")
        print("Location:      " + area_name + ", " + region + ", " + country)
        print("Condition:     " + weather_desc)
        print("Temperature:   " + temp_c + "°C / " + temp_f + "°F")
        print("Feels Like:    " + feels_c + "°C / " + feels_f + "°F")
        print("Humidity:      " + humidity + "%")
        print("Wind Speed:    " + wind_speed + " km/h")
        print("================================================")
        
    except err:
        print("\nError: Failed to fetch weather data.")
        print("Please check your internet connection or verify the city name.")

def main() raises:
    print("=== Mojo Weather CLI ===")
    while True:
        var city = String(get_input("\nEnter city name (or 'exit' to quit): ").strip())
        if city.lower() == "exit":
            print("Goodbye!")
            break
        elif city == "":
            print("Error: Please enter a valid city name.")
        else:
            fetch_weather(city)
