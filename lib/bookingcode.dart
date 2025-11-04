import 'package:flutter/material.dart';
import 'package:planora/api/bookingapi.dart';
import 'package:planora/api/loginapi.dart';

class BookingHistoryPage extends StatefulWidget {
  const BookingHistoryPage({Key? key}) : super(key: key);

  @override
  State<BookingHistoryPage> createState() => _BookingHistoryPageState();
}

class _BookingHistoryPageState extends State<BookingHistoryPage> {
  late Future<List<Map<String, dynamic>>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = fetchBookingHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking History'),
        backgroundColor: const Color.fromARGB(255, 169, 203, 219),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _historyFuture,
        builder: (context, snapshot) {
          // 🔹 Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 🔹 Error state
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error loading bookings:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
            );
          }

          // 🔹 Empty state
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No bookings found.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          // 🔹 Success state
          final bookings = snapshot.data!;

         return ListView.builder(
  itemCount: bookings.length,
  itemBuilder: (context, index) {
    final booking = bookings[index];
    final hotel = booking['HOTELID'];

    // Safe null checks
    final hotelName = hotel != null ? hotel['HotelName'] ?? 'Unknown Hotel' : 'No Hotel Info';
    final rent = hotel != null ? hotel['Rent'] ?? 'N/A' : 'N/A';
    final imageUrl = hotel != null && hotel['Image'] != null
        ? '$baseUrl${hotel['Image']}'
        : null; // Replace with your base URL

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 8),

            Text(
              hotelName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),

            Text('Status: ${booking['status'] ?? 'N/A'}'),
            Text('Date: ${booking['date'] ?? 'N/A'}'),
            Text(
              'Amount: ${rent}',
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),

            if (hotel != null) ...[
              const SizedBox(height: 6),
              Text('Destination: ${hotel['destination'] ?? 'N/A'}'),
              if (hotel['rating'] != null)
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    Text('${hotel['rating']}/5'),
                  ],
                ),
            ],
          ],
        ),
      ),
    );
  },
);}));}}
        