# Parking Lot

This is a simple object-oriented Parking Lot system built with Ruby on Rails (API-only). It uses in-memory storage (no database), and simulates entry/exit points, vehicle parking allocation, and parking fee calculations.

## Ruby version

- Ruby 3.x
- Rails 7.x (API-only)

## System dependencies

- Bundler
- RubyGems

## Configuration

- Slots and entry points are configured in `config/initializers/parking_setup.rb`
- Add or update parking slot distances and types as needed:
    ```ruby
    MemoryStore.entry_points = [
        EntryPoint.new(1, "A"),
        EntryPoint.new(2, "B"),
        EntryPoint.new(3, "C")
    ]

    MemoryStore.slots = [
        ParkingSlot.new(1, :small,  {1 => 1, 2 => 4, 3 => 5}),
        ParkingSlot.new(2, :medium, {1 => 3, 2 => 2, 3 => 3}),
        ParkingSlot.new(3, :large,  {1 => 2, 2 => 1, 3 => 4})
    ]
    ```

For custom setup, you can edit:

- `MemoryStore` logic in `app/services/`
- Parking policies and rates in `ParkingService`

## How to run

1. Clone the repository:
    ````bash
    git clone https://github.com/mghifariyusuf/parking-lot-ruby.git
    cd parking-lot-ruby
    ````

2. Install dependencies:
    ```bash
    bundle install
    ```

3. Run the server:
    ```bash
    rails s
    ```

4. API will be available at `http://localhost:3000`

## How to test

You can manually test using `curl`, Postman, or any API client.

Example:

```bash
curl -X POST http://localhost:3000/park \
  -H "Content-Type: application/json" \
  -d '{"plate": "XYZ123", "vehicle_type": "medium", "entry_point_id": 1}'

{"message":"Parked at slot #3","entry_time":"2025-06-11T19:15:50.823+07:00"}
```

Then to unpark:

```bash
curl -X POST http://localhost:3000/unpark \
  -H "Content-Type: application/json" \
  -d '{"plate": "XYZ123"}'
  
{"message":"Unparked successfully","fee":40}
```

You can reset all parking state simply by restarting the server.