class Bus {
  final int id;
  final String busNumber;
  final String route;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final int totalSeats;
  final int availableSeats;
  final double price;

  Bus({
    required this.id,
    required this.busNumber,
    required this.route,
    required this.departureTime,
    required this.arrivalTime,
    required this.totalSeats,
    required this.availableSeats,
    required this.price,
  });

  factory Bus.fromJson(Map<String, dynamic> json) {
    return Bus(
      id: json['id'] as int,
      busNumber: json['bus_number'] as String,
      route: json['route'] as String,
      departureTime: DateTime.parse(json['departure_time'] as String),
      arrivalTime: DateTime.parse(json['arrival_time'] as String),
      totalSeats: json['total_seats'] as int,
      availableSeats: json['available_seats'] as int,
      price: double.parse(json['price'].toString()),
    );
  }
}