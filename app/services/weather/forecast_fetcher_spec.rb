# spec/services/weather/forecast_fetcher_spec.rb
require "rails_helper"

RSpec.describe Weather::ForecastFetcher do
  let(:address) { "Chennai, India" }

  it "returns success response" do
    result = described_class.call(address)
    expect(result.success?).to be_truthy
  end
end