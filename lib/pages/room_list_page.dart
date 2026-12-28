import 'package:flutter/material.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 800;
  String selectedRoomType = 'All';

  final Map<String, bool> facilities = {
    'Wi-Fi': false,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  final List<Map<String, dynamic>> rooms = [
    {
      'name': 'Deluxe Room',
      'type': 'Deluxe',
      'price': 250.0,
      'description': 'Comfortable room with a queen-size bed.',
      'image': 'https://images.unsplash.com/photo-1611892440504-42a792e24d32',
      'facilities': ['Wi-Fi', 'Breakfast'],
    },
    {
      'name': 'Executive Suite',
      'type': 'Suite',
      'price': 550.0,
      'description': 'Spacious suite with elegant furnishings.',
      'image': 'https://images.unsplash.com/photo-1590490360182-c33d57733427',
      'facilities': ['Wi-Fi', 'Breakfast', 'Parking'],
    },
    {
      'name': 'Family Room',
      'type': 'Family',
      'price': 400.0,
      'description': 'Perfect for families with extra space.',
      'image': 'https://images.unsplash.com/photo-1566665797739-1674de7a421a',
      'facilities': ['Wi-Fi', 'Parking', 'Swimming Pool'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredRooms = rooms.where((room) {
      final price = room['price'] as double;
      final type = room['type'] as String;
      final roomFacilities = room['facilities'] as List<String>;

      final selectedFacilities = facilities.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key);

      return price <= maxPrice &&
          (selectedRoomType == 'All' || type == selectedRoomType) &&
          selectedFacilities.every(roomFacilities.contains);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
        backgroundColor: const Color(0xFF142D4E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find Your Perfect Room',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Text(
              'Maximum Price: RM ${maxPrice.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 16),
            ),

            Slider(
              value: maxPrice,
              min: 100,
              max: 800,
              divisions: 14,
              label: 'RM ${maxPrice.toStringAsFixed(0)}',
              onChanged: (value) {
                setState(() {
                  maxPrice = value;
                });
              },
            ),

            const SizedBox(height: 16),

            const Text(
              'Room Type',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            RadioGroup<String>(
              groupValue: selectedRoomType,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedRoomType = value;
                  });
                }
              },
              child: const Column(
                children: [
                  RadioListTile<String>(title: Text('All'), value: 'All'),
                  RadioListTile<String>(title: Text('Deluxe'), value: 'Deluxe'),
                  RadioListTile<String>(title: Text('Suite'), value: 'Suite'),
                  RadioListTile<String>(title: Text('Family'), value: 'Family'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Additional Facilities',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            ...facilities.keys.map(
              (facility) => CheckboxListTile(
                title: Text(facility),
                value: facilities[facility],
                onChanged: (value) {
                  setState(() {
                    facilities[facility] = value ?? false;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Available Rooms',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            if (filteredRooms.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('No rooms match your preferences.'),
                ),
              ),

            ...filteredRooms.map(
              (room) => Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        room['image'] as String,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 180,
                            color: Colors.blueGrey.shade100,
                            child: const Center(
                              child: Icon(Icons.hotel, size: 70),
                            ),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room['name'] as String,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            'RM ${(room['price'] as double).toStringAsFixed(2)} / night',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF142D4E),
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(room['description'] as String),

                          const SizedBox(height: 12),

                          ExpansionPanelList.radio(
                            children: [
                              ExpansionPanelRadio(
                                value: room['name'] as String,
                                headerBuilder: (context, isExpanded) {
                                  return const ListTile(
                                    title: Text('Room Details & Facilities'),
                                  );
                                },
                                body: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(
                                    'Type: ${room['type']}\n'
                                    'Facilities: ${(room['facilities'] as List<String>).join(', ')}',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
