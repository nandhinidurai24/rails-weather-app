# app/services/weather/forecast_fetcher.rb
module Weather
  class ForecastFetcher
    CACHE_EXPIRY = 30.minutes

    def self.call(address)
      new(address).call
    end

    def initialize(address)
      @address = address
    end

    def call
      location = Geocoder.search(@address).first
      return failure("Invalid address") unless location

      zip_code = location.postal_code
      cache_key = "weather:#{zip_code}"

      cached = Rails.cache.read(cache_key)
      if cached
        return success(cached, from_cache: true)
      end

      forecast = fetch_weather(location.latitude, location.longitude)
      Rails.cache.write(cache_key, forecast, expires_in: CACHE_EXPIRY)

      success(forecast, from_cache: false)
    rescue StandardError => e
      failure(e.message)
    end

    private

    def fetch_weather(lat, lon)
      response = HTTParty.get(
        "https://api.openweathermap.org/data/2.5/weather",
        query: {
          lat: lat,
          lon: lon,
          appid: ENV["OPENWEATHER_API_KEY"],
          units: "metric"
        }
      )

      JSON.parse(response.body)
    end

    def success(data, from_cache:)
      OpenStruct.new(success?: true, data: data, from_cache?: from_cache)
    end

    def failure(error)
      OpenStruct.new(success?: false, error: error)
    end
  end
end