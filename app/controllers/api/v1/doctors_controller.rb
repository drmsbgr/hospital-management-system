class Api::V1::DoctorsController < ApplicationController
  before_action :authenticate_user!

  def index
    doctors = Doctor.all
    doctors = doctors.where(specialty: params[:specialty]) if params[:specialty].present?

    if params[:date].present?
      date = Date.parse(params[:date])
      day_of_week = date.wday
      doctors = doctors.joins(:availabilities).where(availabilities: { day_of_week: day_of_week })
    end

    @pagy, @doctors = pagy(doctors)

    render json: DoctorSerializer.new(@doctors, { meta: pagy_metadata(@pagy) }).serializable_hash
  end
end
