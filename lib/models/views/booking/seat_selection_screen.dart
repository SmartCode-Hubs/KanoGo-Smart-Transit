import 'package:flutter/material.dart';
import '../../bus_model.dart';
import '../../utils/constants.dart';

class SeatSelectionScreen extends StatefulWidget {
  final BusModel bus;

  const SeatSelectionScreen({super.key, required this.bus});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final List<String> _selectedSeats = [];
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _destinationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bus = widget.bus;

    return Scaffold(
      appBar: AppBar(title: Text('Bus ${bus.busNumber}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bus Info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${bus.from} → ${bus.to}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Departure: ${bus.formattedDeparture}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: bus.statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            bus.status.toString().split('.').last,
                            style: TextStyle(
                              color: bus.statusColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Fare: ₦${bus.fare}'),
                        Text('Available: ${bus.availableSeats} seats'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Passenger Details Form (from PDF)
            const Text(
              'Passenger Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter passenger name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _destinationController,
                    decoration: const InputDecoration(
                      labelText: 'Destination',
                      hintText: 'Where are you going?',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter destination';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Seat Selection
            const Text(
              'Select Seats',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Maximum booking: ${AppConstants.maxBookingMinutes} mins before departure',
              style: const TextStyle(color: Colors.orange, fontSize: 12),
            ),
            const SizedBox(height: 16),

            // Seat Map
            _buildSeatMap(),
            const SizedBox(height: 24),

            // Selected Seats
            if (_selectedSeats.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Selected Seats: ${_selectedSeats.join(', ')}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Total: ₦${bus.fare * _selectedSeats.length}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryGreen,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Book Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _selectedSeats.isEmpty ? null : _proceedToBooking,
                child: const Text('Book & Generate QR Code'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeatMap() {
    return Column(
      children: [
        // Driver seat
        Container(
          margin: const EdgeInsets.only(bottom: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.person, size: 20),
              ),
              const SizedBox(width: 8),
              const Text('Driver'),
            ],
          ),
        ),

        // Seat rows
        for (int row = 0; row < 10; row++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSeat('${String.fromCharCode(65 + row)}1'),
                const SizedBox(width: 8),
                _buildSeat('${String.fromCharCode(65 + row)}2'),
                const SizedBox(width: 20), // Aisle
                _buildSeat('${String.fromCharCode(65 + row)}3'),
                const SizedBox(width: 8),
                _buildSeat('${String.fromCharCode(65 + row)}4'),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSeat(String seatNumber) {
    final isSelected = _selectedSeats.contains(seatNumber);
    final isBooked =
        seatNumber == 'A5' || seatNumber == 'B3'; // Example booked seats

    return InkWell(
      onTap: isBooked
          ? null
          : () {
              setState(() {
                if (isSelected) {
                  _selectedSeats.remove(seatNumber);
                } else {
                  if (_selectedSeats.length < 4) {
                    // Max 4 seats per booking
                    _selectedSeats.add(seatNumber);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Maximum 4 seats per booking'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  }
                }
              });
            },
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: isBooked
              ? Colors.grey.shade400
              : isSelected
              ? AppConstants.primaryGreen
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            seatNumber,
            style: TextStyle(
              color: isBooked || isSelected ? Colors.white : Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _proceedToBooking() {
    if (_formKey.currentState?.validate() ?? false) {
      // Generate QR Code and navigate to confirmation
      Navigator.pushNamed(
        context,
        '/booking-confirmation',
        arguments: {
          'bus': widget.bus,
          'seats': _selectedSeats,
          'passenger': _nameController.text,
          'destination': _destinationController.text,
          'total': widget.bus.fare * _selectedSeats.length,
        },
      );
    }
  }
}
