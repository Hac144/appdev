class Event {
  final String name;
  final String category;
  final String image;
  final String location;
  final String date;
  final String time;
  final int price;
  final double rating;
  final String description;
  final String organizer;
  final int seats;

  Event({
    required this.name,
    required this.category,
    required this.image,
    required this.location,
    required this.date,
    required this.time,
    required this.price,
    required this.rating,
    required this.description,
    required this.organizer,
    required this.seats,
  });
}