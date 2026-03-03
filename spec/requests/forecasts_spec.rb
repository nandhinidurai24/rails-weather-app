# spec/requests/forecasts_spec.rb
require "rails_helper"

RSpec.describe "Forecasts", type: :request do
  it "creates forecast" do
    post forecasts_path, params: { address: "Chennai" }
    expect(response).to have_http_status(:ok)
  end
end