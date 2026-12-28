import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? checkInDate;
  DateTime? checkOutDate;

  Future<void> selectDate(bool isCheckIn) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final earliestDate = isCheckIn
        ? today
        : checkInDate == null
        ? today.add(const Duration(days: 1))
        : checkInDate!.add(const Duration(days: 1));

    final lastDate = DateTime(today.year + 3);

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: earliestDate,
      firstDate: earliestDate,
      lastDate: lastDate,
    );

    if (!mounted || selectedDate == null) return;

    setState(() {
      if (isCheckIn) {
        checkInDate = selectedDate;
        checkOutDate = null;
      } else {
        checkOutDate = selectedDate;
      }
    });
  }

  String formatDate(DateTime? date) {
    if (date == null) return 'Select Date';

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LuxeStay Dashboard'),
        backgroundColor: const Color(0xFF142D4E),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to LuxeStay!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF142D4E),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Experience comfort, elegance, and luxury.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://images.unsplash.com/photo-1566073771259-6a8506099945',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 220,
                    color: Colors.blueGrey.shade100,
                    child: const Center(
                      child: Icon(
                        Icons.hotel,
                        size: 80,
                        color: Color(0xFF142D4E),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'LuxeStay Grand Hotel',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              'Enjoy premium rooms, relaxing facilities, and exceptional hospitality.',
            ),

            const SizedBox(height: 30),

            const Text(
              'Select Your Stay Dates',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text('Check-in Date'),
                subtitle: Text(formatDate(checkInDate)),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => selectDate(true),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(Icons.event_available),
                title: const Text('Check-out Date'),
                subtitle: Text(formatDate(checkOutDate)),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => selectDate(false),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/rooms');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF142D4E),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'View Available Rooms',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
