class TempsController < ApplicationController
  # GET /temps
  def index
  end

  # GET /temps/88061
  def show
    # given zip_code
    # double check it exists
    if ZipCode.exists?(zip_code: temp_params[:id])
      @results = WeatherApi.fetch_weather_for_zip_code temp_params[:id]
    else
      # unknown zip_code
      # render error message
      # redirect to index
      redirect_to temps_path, alert: "Unknown zip code"
    end
  end

  # POST /temps
  def create
    redirect_to temp_url temp_params[:id]
  end

  private
    # Only allow a list of trusted parameters through.
    def temp_params
      params.permit :id
    end
end
