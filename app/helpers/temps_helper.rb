module TempsHelper
  def small_icon icon
    "#{AppConfig.weather_api.icon_url}#{icon}#{AppConfig.weather_api.icon_small}"
  end

  def medium_icon icon
    "#{AppConfig.weather_api.icon_url}#{icon}#{AppConfig.weather_api.icon_medium}"
  end

  def large_icon icon
    "#{AppConfig.weather_api.icon_url}#{icon}#{AppConfig.weather_api.icon_large}"
  end
end
