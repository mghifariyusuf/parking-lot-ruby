class ParkingController < ApplicationController
  def park
    ticket = ParkingService.park(
      plate: params[:plate],
      vehicle_type: params[:vehicle_type],
      entry_point_id: params[:entry_point_id].to_i
    )

    if ticket
      render json: {
        message: "Parked at slot ##{ticket.slot.id}",
        entry_time: ticket.entry_time
      }
    else
      render json: { error: "No available slots" }, status: :unprocessable_entity
    end
  end

  def unpark
    fee = ParkingService.unpark(plate: params[:plate])

    if fee
      render json: { message: "Unparked successfully", fee: fee }
    else
      render json: { error: "Active parking not found" }, status: :not_found
    end
  end
end
