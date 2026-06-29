import 'package:flutter/material.dart';
import '../models/event.dart';
import 'booking_screen.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        title: Text(event.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              event.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    event.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange),
                      const SizedBox(width: 5),
                      Text(
                        event.rating.toString(),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: Text(event.date),
                    subtitle: Text(event.time),
                  ),

                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(event.location),
                  ),

                  ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(event.organizer),
                  ),

                  ListTile(
                    leading: const Icon(Icons.event_seat),
                    title: Text("${event.seats} Seats Available"),
                  ),

                  ListTile(
                    leading: const Icon(Icons.currency_rupee),
                    title: Text(
                      event.price == 0
                          ? "FREE ENTRY"
                          : "₹${event.price}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "About Event",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    event.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Event Schedule",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.access_time),
                      title: Text("09:00 AM - Registration"),
                    ),
                  ),

                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.mic),
                      title: Text("10:00 AM - Main Session"),
                    ),
                  ),

                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.restaurant),
                      title: Text("01:00 PM - Lunch Break"),
                    ),
                  ),

                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.celebration),
                      title: Text("03:00 PM - Closing Ceremony"),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text(
                        "Book Now",
                        style: TextStyle(fontSize: 18),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BookingScreen(
                              event: event,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}