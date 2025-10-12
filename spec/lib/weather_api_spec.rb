require 'weather_api'

RSpec.describe WeatherApi do
  context 'fetch_weather_for_zip_code' do
    context 'cached' do
      it 'fetches weather from the cache' do
        results_for_cache = {
                current_temp: 45,
                feels_like:   46,
                description:  "cloudy",
                current_icon: "04d",
                forcast_high: 55,
                forcast_low:  41
        }
        Rails.cache.write '88061', results_for_cache
        expected = results_for_cache.dup
        expected[:cached] = true
        expect(Rails.cache.fetch '88061').to eq results_for_cache
        expect(WeatherApi).not_to receive(:fetch_uncached_weather_for_zip_code)
        expect(WeatherApi.fetch_weather_for_zip_code '88061').to eq expected
      end
    end

    context 'unchached' do
      it 'calls weather api fetch' do
        Rails.cache.delete '88061'
        results = {
                current_temp: 55,
                feels_like:   56,
                description:  "cloudy",
                current_icon: "04d",
                forcast_high: 65,
                forcast_low:  41
        }
        expected = results.dup
        expected[:cached] = false
        expect(WeatherApi).to receive(:fetch_uncached_weather_for_zip_code).and_return results
        expect(WeatherApi.fetch_weather_for_zip_code '88061').to eq expected
      end
    end
  end

  context 'fetch_uncached_weather_for_zip_code' do
    xit 'fetches weather from api' do
      # todo lookup how to mock api requests
      expected = {}
      #expect(HTTParty).to receive(:get).and_return json_response
      expect(WeatherApi.fetch_uncached_weather_for_zip_code '88061').to eq expected
    end
  end
end
