# Handles the creation and processing of booking requests.
class BookingsController < ApplicationController
  def new
    @booking = Booking.new(event_type: params[:event_type])
  end

  def create
    @booking = Booking.new(booking_params)
    if @booking.save
      redirect_to root_path, notice: "Thank you! Your booking request has been received. We will contact you shortly."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def booking_params
    params.require(:booking).permit(:name, :email, :event_date, :event_type, :notes)
  end
end
