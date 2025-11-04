import 'package:flutter/material.dart';
import 'package:planora/api/bookingapi.dart';
import 'package:planora/api/hotelapi.dart';
import 'package:planora/api/loginapi.dart';
import 'package:planora/api/package.dart' hide dio;

class hotelbk extends StatefulWidget {
  const hotelbk({super.key});

  @override
  State<hotelbk> createState() => _hotelbkState();
}

class _hotelbkState extends State<hotelbk> {
  List<dynamic> hotel = [];

  Future<void> gethotel() async {
    final data = await fetchHotels();
    setState(() {
      hotel = data;
    });
  }



  
  Widget _buildRatingStars(dynamic rating) {
    final int rate = int.tryParse(rating.toString()) ?? 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        5,
        (index) => Icon(
          index < rate ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 20,
        ),
      ),
    );
  }

  //  Date picker function
 Future<DateTime?> _pickDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color.fromARGB(255, 169, 203, 219),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    return picked;
  }


  @override
  void initState() {
    super.initState();
    gethotel();
  }
  // ✅ Main build
  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 169, 203, 219),
        title: const Text(
          'Book Now',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://images.rawpixel.com/image_social_landscape/czNmcy1wcml2YXRlL3Jhd3BpeGVsX2ltYWdlcy93ZWJzaXRlX2NvbnRlbnQvdHAyNTAtYmFja2dyb3VuZC0xMS14LWt6cnYzNGh4LmpwZw.jpg?s=4FJHZIjVcyrK06CPxOsOaXUOA-QEFM0tUkRcOU7FvSk',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: hotel.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: hotel.map((hotelItem) {
                    return Card(
                      margin: const EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 6,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                '$baseUrl${hotelItem['Image']}',
                                fit: BoxFit.cover,
                                height: 200,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image, size: 100),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              hotelItem['HotelName'] ?? 'Unknown Hotel',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              hotelItem['destination'] ?? '',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            _buildRatingStars(hotelItem['rating']),
                            const SizedBox(height: 8),
                            Text(
                              'Rent: ${hotelItem['Rent'] ?? 'N/A'}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Facilities: ${hotelItem['Facilities'] ?? 'Not available'}',
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 15),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromARGB(255, 182, 204, 223),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 10),
                              ),
                              onPressed: () async {
                                // 1️⃣ Pick a date
                                final pickedDate = await _pickDate(context);
                                if (pickedDate == null) return; // user canceled

                                final dateString =
                                    pickedDate.toIso8601String().split('T')[0];

                                // 2️⃣ Show confirmation dialog
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: Text(
                                        'Book ${hotelItem['HotelName']}',
                                        textAlign: TextAlign.center,
                                      ),
                                      content: Text(
                                        'Confirm booking for $dateString?',
                                        textAlign: TextAlign.center,
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            postconfirm(
                                                context, hotelItem['id'], dateString);
                                          },
                                          child: const Text('Confirm'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: const Text('Book Now'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
      ),
    );
  }
}
