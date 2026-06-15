import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({super.key});

  final List<ServiceItem> services = const [
    ServiceItem(
      icon: Icons.track_changes,
      label: 'Live Track',
      color: AppConstants.primaryGreen,
    ),
    ServiceItem(
      icon: Icons.book_online,
      label: 'Book Seat',
      color: AppConstants.accentAmber,
    ),
    ServiceItem(
      icon: Icons.credit_card,
      label: 'TopUp Card',
      color: AppConstants.accentBlue,
    ),
    ServiceItem(
      icon: Icons.qr_code,
      label: 'My Tickets',
      color: Colors.purple,
    ),
    ServiceItem(
      icon: Icons.route,
      label: 'Routes',
      color: Colors.orange,
    ),
    ServiceItem(
      icon: Icons.near_me,
      label: 'Nearby',
      color: Colors.teal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return _buildServiceItem(context, service);
      },
    );
  }

  Widget _buildServiceItem(BuildContext context, ServiceItem service) {
    return InkWell(
      onTap: () {
        _handleNavigation(context, service.label);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: service.color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                service.icon,
                color: service.color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              service.label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _handleNavigation(BuildContext context, String label) {
    switch (label) {
      case 'Live Track':
        Navigator.pushNamed(context, '/live-tracking');
        break;
      case 'Book Seat':
        Navigator.pushNamed(context, '/bus-list');
        break;
      case 'TopUp Card':
        Navigator.pushNamed(context, '/topup');
        break;
      case 'My Tickets':
        // Already on tickets page
        break;
      case 'Routes':
        // Navigate to routes
        break;
      case 'Nearby':
        // Navigate to nearby stops
        break;
    }
  }
}

class ServiceItem {
  final IconData icon;
  final String label;
  final Color color;

  const ServiceItem({
    required this.icon,
    required this.label,
    required this.color,
  });
}