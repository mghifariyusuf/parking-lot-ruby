require Rails.root.join('app/services/memory_store')
require Rails.root.join('app/services/parking_service')

MemoryStore.reset!

MemoryStore.entry_points = [
  EntryPoint.new(1, "A"),
  EntryPoint.new(2, "B"),
  EntryPoint.new(3, "C")
]

MemoryStore.slots = [
  ParkingSlot.new(1, :small, {1 => 1, 2 => 4, 3 => 5}),
  ParkingSlot.new(2, :medium, {1 => 3, 2 => 2, 3 => 3}),
  ParkingSlot.new(3, :large, {1 => 2, 2 => 1, 3 => 4})
]
