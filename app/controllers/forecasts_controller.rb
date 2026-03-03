# app/controllers/forecasts_controller.rb
class ForecastsController < ApplicationController
  def new; end

  def create
    address = params[:address]

    result = Weather::ForecastFetcher.call(address)

    if result.success?
      @forecast = ForecastPresenter.new(result.data)
      @from_cache = result.from_cache?
      render :show
    else
      flash[:error] = result.error
      render :new
    end
  end
end