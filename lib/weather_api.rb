require 'httparty'

module WeatherApi
  extend self

  # can't use this pattern, since cache hit/miss is to be shown
  #     Rails.cache.fetch(zip_code, expires_in: 30.minutes) do
  #       expensive_calculation
  #     end
  def fetch_weather_for_zip_code zip_code
    result = Rails.cache.fetch zip_code
    if result
      result[:cached] = true
    else
      # fetch weather and return
      result = fetch_uncached_weather_for_zip_code zip_code
      Rails.cache.write zip_code, result, expires_in: 30.minutes
      result[:cached] = false
    end
    result
  end

  def fetch_uncached_weather_for_zip_code zip_code
    zip = ZipCode.find_by_zip_code zip_code
    url = "#{AppConfig.weather_api.url}?units=imperial&lat=#{zip.lat}&lon=#{zip.lon}&appid=#{AppConfig.weather_api.api_key}"
    response = HTTParty.get(url)
    #json_data = JSON.parse response
    #  response = {
    #    "current":{
    #      "temp":55,
    #      "feels_like":56,
    #      "weather":{
    #        "description":"broken clouds",
    #        "icon": "04d"
    #      }
    #    },
    #    "daily":{
    #      "temp":{
    #        "min":44,
    #        "max":66
    #      }
    #    }
    #  }
    result = {
              current_temp: response.parsed_response["current"]["temp"].round,
              feels_like:   response.parsed_response["current"]["feels_like"].round,
              description:  response.parsed_response["current"]["weather"].first["description"],
              current_icon: response.parsed_response["current"]["weather"].first["icon"],
              forcast_high: response.parsed_response["daily"].first["temp"]["max"].round,
              forcast_low:  response.parsed_response["daily"].first["temp"]["min"].round
    }
  end
end
