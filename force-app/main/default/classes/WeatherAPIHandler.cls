public with sharing class WeatherAPIHandler {
    
    // Define structure of JSON response
    public class CurrentWeatherUnits {
        public String timeofwaether;
        public String interval;
        public String temperature;
        public String windspeed;
        public String winddirection;
        public String is_day;
        public String weathercode;
    }
    
    public class CurrentWeather {
        public String timeofwaether;
        public Integer interval;
        public Decimal temperature;
        public Decimal windspeed;
        public Decimal winddirection;
        public Integer is_day;
        public Integer weathercode;
    }
    
    public class WeatherResponse {
        public Decimal latitude;
        public Decimal longitude;
        public Decimal generationtime_ms;
        public Integer utc_offset_seconds;
        public String timezone;
        public String timezone_abbreviation;
        public Decimal elevation;
        public CurrentWeatherUnits current_weather_units;
        public CurrentWeather current_weather;
    }
    
    public static WeatherResponse getWeather(Decimal latitude, Decimal longitude) {
        String endpoint = 'https://api.open-meteo.com/v1/forecast?latitude=' 
                           + latitude 
                           + '&longitude=' + longitude 
                           + '&current_weather=true';
        
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('GET');
        request.setTimeout(60000);
        
        HttpResponse response = http.send(request);
        System.debug('Response: ' + response.getBody());
        
        if (response.getStatusCode() == 200) {
            WeatherResponse result = (WeatherResponse) JSON.deserialize(response.getBody(), WeatherResponse.class);
            return result;
        } else {
            System.debug('Error: ' + response.getStatusCode() + ' ' + response.getBody());
            return null;
        }
    }
}

