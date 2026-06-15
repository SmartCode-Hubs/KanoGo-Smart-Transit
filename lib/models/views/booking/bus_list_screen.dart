import 'package:flutter/material.dart';
import '../../bus_model.dart';
import '../../utils/constants.dart';
import '../../widgets/bus_card.dart';

class BusListScreen extends StatefulWidget {
  const BusListScreen({super.key});

  @override
  State<BusListScreen> createState() => _BusListScreenState();
}

class _BusListScreenState extends State<BusListScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', '8am-10am', '10am-12pm', '12pm-4pm'];

  final List<BusModel> _buses = [
    BusModel(
      id: '1',
      busNumber: 'M007',
      routeId: 'R1',
      driverName: 'Ali Musa',
      driverPhone: '08012345678',
      capacity: 40,
      currentPassengers: 15,
      status: BusStatus.onTime,
      crowdLevel: CrowdLevel.medium,
      departureTime: DateTime.now().copyWith(hour: 8, minute: 30),
      from: 'Terminus',
      to: 'Vom Junction',
      fare: 150,
      seats: {},
    ),
    BusModel(
      id: '2',
      busNumber: 'M025',
      routeId: 'R2',
      driverName: 'Musa Adamu',
      driverPhone: '08087654321',
      capacity: 40,
      currentPassengers: 32,
      status: BusStatus.delayed,
      crowdLevel: CrowdLevel.high,
      departureTime: DateTime.now().copyWith(hour: 8, minute: 40),
      estimatedArrival: DateTime.now().copyWith(hour: 9, minute: 5),
      from: 'British',
      to: 'Gyel',
      fare: 200,
      delayMinutes: 2,
      seats: {},
    ),
    BusModel(
      id: '3',
      busNumber: 'M032',
      routeId: 'R3',
      driverName: 'John Paul',
      driverPhone: '08011223344',
      capacity: 40,
      currentPassengers: 8,
      status: BusStatus.delayed,
      crowdLevel: CrowdLevel.low,
      departureTime: DateTime.now().copyWith(hour: 9, minute: 5),
      from: 'Airport',
      to: 'City Center',
      fare: 180,
      delayMinutes: 2,
      seats: {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Buses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Filters
          Container(
            height: 50,
            margin: const EdgeInsets.all(16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(filter),
                    selected: _selectedFilter == filter,
                    onSelected: (selected) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                    selectedColor: AppConstants.primaryGreen.withOpacity(0.2),
                    checkmarkColor: AppConstants.primaryGreen,
                  ),
                );
              },
            ),
          ),

          // Bus List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _buses.length,
              itemBuilder: (context, index) {
                final bus = _buses[index];
                return BusCard(
                  bus: bus,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/seat-selection',
                      arguments: bus,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Buses',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ..._filters.map(
                (filter) => RadioListTile<String>(
                  title: Text(filter),
                  value: filter,
                  groupValue: _selectedFilter,
                  onChanged: (value) {
                    setState(() {
                      _selectedFilter = value!;
                    });
                    Navigator.pop(context);
                  },
                  activeColor: AppConstants.primaryGreen,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
