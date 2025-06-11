class MemoryStore
  class << self
    attr_accessor :entry_points, :slots, :tickets, :vehicles

    def reset!
      @entry_points = []
      @slots = []
      @tickets = []
      @vehicles = {}
    end
  end
end

MemoryStore.reset!
