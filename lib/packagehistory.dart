import 'package:flutter/material.dart';
import 'package:planora/api/loginapi.dart';
import 'package:planora/api/pakagehistoryapi.dart';

class History extends StatefulWidget {
  const History({Key? key}) : super(key: key);

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  late Future<List<Map<String, dynamic>>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = fetchpackageHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Package History'),
        backgroundColor: const Color.fromARGB(255, 169, 203, 219),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
       future: _historyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error loading bookings:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No bookings found.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          final bookings = snapshot.data!;

          return ListView.builder(
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final booking = bookings[index];
              final packageField = booking['PACKAGEID'];

              // ✅ Ensure PACKAGEID is a Map
              Map<String, dynamic>? package;
              if (packageField is Map<String, dynamic>) {
                package = packageField;
              }

              final packageName = package?['place'] ?? 'Unknown Package';
              final Price = package?['Price'] ?? 'N/A';
              final Duration = package?['Duration'] ?? 'N/A';
              final rating = package?['rating'];
             
              final accomadation = package?['accomadation'];
              final image = package?['image'] != null
                  ? '$baseUrl${package?['image']}'
                  : null;

              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (image != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            image,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      const SizedBox(height: 8),
                      Text(
                        packageName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text('Status: ${booking['status'] ?? 'N/A'}'),
                      Text('Date: ${booking['date'] ?? 'N/A'}'),
                      Text(
                        'Amount: $Price',
                        style: const TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (package != null) ...[
                        const SizedBox(height: 6),
                        Text('Duration : $Duration'),
                        Text('Accomadation : $accomadation'),
                        if (rating != null)
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 18),
                              Text('$rating/5'),
                            ],
                          ),
                      ] else
                        const Text(
                          '⚠️ Package details unavailable',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
