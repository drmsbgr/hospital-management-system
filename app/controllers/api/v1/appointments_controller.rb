class Api::V1::AppointmentsController < ApplicationController
  before_action :authenticate_user!

  def create
    unless current_user.patient?
      render json: { error: "Only patients can book appointments" }, status: :forbidden
      return
    end

    appointment = Appointment.new(appointment_params)
    
    if appointment.save
      render json: AppointmentSerializer.new(appointment).serializable_hash, status: :created
    else
      render json: { errors: appointment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    appointment = Appointment.find(params[:id])
    
    unless current_user.admin? || appointment.patient.user == current_user || appointment.doctor.user == current_user
      render json: { error: "Not authorized to view this appointment" }, status: :forbidden
      return
    end

    render json: AppointmentSerializer.new(appointment).serializable_hash
  end

  private

  def appointment_params
    params.require(:appointment).permit(:doctor_id, :patient_id, :start_time, :notes)
  end
end
