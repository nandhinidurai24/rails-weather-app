# app/presenters/forecast_presenter.rb
class ForecastPresenter
  def initialize(data)
    @data = data
  end

  def temperature
    @data.dig("main", "temp")
  end

  def high
    @data.dig("main", "temp_max")
  end

  def low
    @data.dig("main", "temp_min")
  end

  def condition
    @data.dig("weather", 0, "description")
  end

  def city
    @data["name"]
  end
end