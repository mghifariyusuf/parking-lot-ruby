class EntryPoint
  attr_reader :id, :name

  def initialize(id, name)
    @id, @name = id, name
  end
end

class ParkingSlot
  attr_reader :id, :slot_type, :distances
  attr_accessor :available

  def initialize(id, slot_type, distances)
    @id = id
    @slot_type = slot_type # :small, :medium, :large
    @distances = distances # { entry_point_id => distance }
    @available = true
  end

  def available_for?(vehicle_type)
    case vehicle_type
    when :small then true
    when :medium then slot_type != :small
    when :large then slot_type == :large
    end
  end
end

class Vehicle
  attr_accessor :plate, :vehicle_type

  def initialize(plate, vehicle_type)
    @plate = plate
    @vehicle_type = vehicle_type
  end
end

class ParkingTicket
  attr_accessor :vehicle, :slot, :entry_point, :entry_time, :exit_time

  def initialize(vehicle, slot, entry_point)
    @vehicle = vehicle
    @slot = slot
    @entry_point = entry_point
    @entry_time = Time.now
    @exit_time = nil
  end

  def total_hours
    (((exit_time || Time.now) - entry_time) / 3600.0).ceil
  end

  def fee
    hours = total_hours
    full_days = hours / 24
    extra_hours = hours % 24
    fee = full_days * 5000

    if extra_hours <= 3
      fee += 40
    else
      excess = extra_hours - 3
      per_hour_rate = case slot.slot_type
                      when :small then 20
                      when :medium then 60
                      when :large then 100
                      end
      fee += 40 + (per_hour_rate * excess)
    end

    fee
  end
end

class ParkingService
  def self.park(plate:, vehicle_type:, entry_point_id:)
    vehicle = MemoryStore.vehicles[plate] ||= Vehicle.new(plate, vehicle_type.to_sym)

    # If last ticket exited within 1 hour, continue
    last_ticket = MemoryStore.tickets.reverse.find { |t| t.vehicle.plate == plate }
    if last_ticket && last_ticket.exit_time && Time.now - last_ticket.exit_time <= 3600
      last_ticket.exit_time = nil
      return last_ticket
    end

    entry = MemoryStore.entry_points.find { |e| e.id == entry_point_id }
    raise "Entry point not found" unless entry

    slot = MemoryStore.slots
                      .select(&:available)
                      .select { |s| s.available_for?(vehicle.vehicle_type) }
                      .min_by { |s| s.distances[entry.id] }

    return nil unless slot

    slot.available = false
    ticket = ParkingTicket.new(vehicle, slot, entry)
    MemoryStore.tickets << ticket
    ticket
  end

  def self.unpark(plate:)
    ticket = MemoryStore.tickets.find { |t| t.vehicle.plate == plate && t.exit_time.nil? }
    return nil unless ticket

    ticket.exit_time = Time.now
    ticket.slot.available = true
    ticket.fee
  end
end
