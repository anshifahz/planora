import 'package:flutter/material.dart';

// Your imports
import 'package:planora/complaint.dart';
import 'package:planora/package.dart';
import 'package:planora/hotelview.dart';
import 'package:planora/bookingcode.dart';
import 'package:planora/chatbot.dart';
import 'package:planora/feedback.dart';
import 'package:planora/packagehistory.dart';
import 'package:planora/upload.dart';

class IconCardGrid extends StatelessWidget {
  const IconCardGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define items for the grid
    final List<_PageItem> items = [
      _PageItem(Icons.upload_file, 'Upload File', const UploadResultPage()),
      _PageItem(Icons.card_travel, 'Packages', TouristPackageDetail()),
      _PageItem(Icons.hotel, 'Hotels', const hotelbk()),
      _PageItem(Icons.history, 'Hotel history', const BookingHistoryPage()),
      _PageItem(Icons.history, 'Package history', const History()),
      _PageItem(Icons.chat, 'Chatbot',  ChatbotPage()),
      _PageItem(Icons.feedback, 'Feedback',  FeedbackPage()),
      _PageItem(Icons.report_problem_outlined, 'Complaint', const ComplaintUser()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Pages'),
        backgroundColor: const Color(0xFF607D8B), // blue-grey
        centerTitle: true,
        elevation: 4,
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 18,
            mainAxisSpacing: 22,
            childAspectRatio: 1, // Keeps cards square
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return _buildIconCard(context, item);
          },
        ),
      ),
    );
  }

  /// Builds each card widget with improved alignment
  Widget _buildIconCard(BuildContext context, _PageItem item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => item.page),
        );
      },
      child: Card(
        color: const Color(0xFF0D1B2A), // deep navy
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFFECECEC), width: 1),
        ),
        elevation: 6,
        shadowColor: Colors.white24,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item.icon, size: 48, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15.5,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Simple data model for grid items
class _PageItem {
  final IconData icon;
  final String label;
  final Widget page;

  const _PageItem(this.icon, this.label, this.page);
}
