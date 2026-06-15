import 'package:flutter/material.dart';
import '../utils/responsive_utils.dart';
import '../utils/constants.dart';
import '../widgets/base_screen.dart';
import '../widgets/card_layout_widgets.dart';
import '../widgets/form_widgets.dart';
import '../widgets/loading_error_widgets.dart';

/// Example implementation of professional UI components
/// This demonstrates best practices for building screens in KanoGo

class ExampleDashboardScreen extends StatefulWidget {
  const ExampleDashboardScreen({super.key});

  @override
  State<ExampleDashboardScreen> createState() => _ExampleDashboardScreenState();
}

class _ExampleDashboardScreenState extends State<ExampleDashboardScreen> {
  final bool _isLoading = false;
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarTitle: 'My Trips',
      showAppBar: true,
      showAppBarBackButton: false,
      appBarActions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No new notifications')),
            );
          },
        ),
      ],
      isLoading: _isLoading,
      hasError: _hasError,
      errorMessage: 'Failed to load trips',
      onRetry: () {
        setState(() => _hasError = false);
      },
      bodyScroll: true,
      bodyChildren: [
        // Welcome section
        StyledContainer(
          backgroundColor: AppConstants.primaryGreen,
          padding: const EdgeInsets.all(AppSpacing.lg),
          margin: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back!',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'You have 2 upcoming trips',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),

        // Info box
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: InfoBox(
            message: 'Complete your profile to unlock exclusive discounts!',
            type: InfoBoxType.info,
            onDismiss: () => setState(() {}),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // Section header with action
        SectionHeader(
          title: 'Recent Trips',
          actionText: 'View All',
          onActionPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Navigate to all trips')),
            );
          },
        ),

        // Trip cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            children: [
              _buildTripCard(
                context,
                tripName: 'Lagos to Ibadan',
                date: '16 Mar 2024',
                time: '09:00 AM',
                status: 'In Progress',
                statusColor: Colors.orange,
              ),
              const SizedBox(height: AppSpacing.lg),
              _buildTripCard(
                context,
                tripName: 'Abuja to Kaduna',
                date: '17 Mar 2024',
                time: '02:00 PM',
                status: 'Confirmed',
                statusColor: AppConstants.primaryGreen,
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // Expandable section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: ExpandableContainer(
            title: 'Trip Details',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow('Booking Ref', '#KG123456'),
                const SizedBox(height: AppSpacing.md),
                _buildDetailRow('Passenger Name', 'John Doe'),
                const SizedBox(height: AppSpacing.md),
                _buildDetailRow('Seat Number', '12A'),
                const SizedBox(height: AppSpacing.md),
                _buildDetailRow('Amount Paid', '₦5,000'),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // Progress indicator
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Trip Progress',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              StepProgressIndicator(
                currentStep: 2,
                totalSteps: 4,
                labels: ['Booked', 'Confirmed', 'In Transit', 'Completed'],
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }

  Widget _buildTripCard(
    BuildContext context, {
    required String tripName,
    required String date,
    required String time,
    required String status,
    required Color statusColor,
  }) {
    return AppCard(
      clickable: true,
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('View $tripName details')));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tripName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      '$date • $time',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('View Details'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Track'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
      ],
    );
  }
}

/// Example form screen implementation
class ExampleBookingFormScreen extends StatefulWidget {
  const ExampleBookingFormScreen({super.key});

  @override
  State<ExampleBookingFormScreen> createState() =>
      _ExampleBookingFormScreenState();
}

class _ExampleBookingFormScreenState extends State<ExampleBookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _selectedRoute;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);

      // Simulate API call
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _isSubmitting = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Booking submitted successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormScreen(
      title: 'New Booking',
      showBackButton: true,
      formKey: _formKey,
      onSubmit: _isSubmitting ? null : _submitForm,
      formFields: [
        // Name field
        CustomFormField(
          label: 'Full Name',
          hint: 'Enter your full name',
          controller: _nameController,
          prefixIcon: Icons.person,
          validator: FormValidators.requiredValidator,
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: AppSpacing.lg),

        // Email field
        CustomFormField(
          label: 'Email Address',
          hint: 'Enter your email',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: Icons.email,
          validator: FormValidators.emailValidator,
        ),
        const SizedBox(height: AppSpacing.lg),

        // Phone field
        CustomFormField(
          label: 'Phone Number',
          hint: 'Enter your phone number',
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          prefixIcon: Icons.phone,
          validator: FormValidators.phoneValidator,
        ),
        const SizedBox(height: AppSpacing.lg),

        // Route selection
        CustomDropdownField<String>(
          label: 'Select Route',
          hint: 'Choose your route',
          prefixIcon: Icons.location_on,
          initialValue: _selectedRoute,
          items: [
            DropdownMenuItem(
              value: 'lagos_ibadan',
              child: Text('Lagos → Ibadan'),
            ),
            DropdownMenuItem(
              value: 'abuja_kaduna',
              child: Text('Abuja → Kaduna'),
            ),
            DropdownMenuItem(
              value: 'portharcourt_enugu',
              child: Text('Port Harcourt → Enugu'),
            ),
          ],
          onChanged: (value) {
            setState(() => _selectedRoute = value);
          },
          validator: FormValidators.requiredValidator,
        ),
        const SizedBox(height: AppSpacing.lg),

        // Date picker
        DateTimePickerField(
          label: 'Travel Date',
          hint: 'Select travel date',
          allowPastDates: false,
          onChanged: (_) {},
        ),
        const SizedBox(height: AppSpacing.lg),

        // Info box
        InfoBox(
          message:
              'Please review all details before submitting. A confirmation email will be sent.',
          type: InfoBoxType.info,
        ),
      ],
      submitButtonText: _isSubmitting ? 'Submitting...' : 'Complete Booking',
    );
  }
}

/// Example list screen with different states
class ExampleListScreen extends StatefulWidget {
  const ExampleListScreen({super.key});

  @override
  State<ExampleListScreen> createState() => _ExampleListScreenState();
}

class _ExampleListScreenState extends State<ExampleListScreen> {
  late List<String> _items;
  bool _isLoading = false;
  final bool _hasError = false;
  final bool _isEmpty = false;

  @override
  void initState() {
    super.initState();
    _items = [];
    _loadData();
  }

  void _loadData() {
    setState(() => _isLoading = true);

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _items = [
            'Trip 1 - Lagos to Ibadan',
            'Trip 2 - Abuja to Kaduna',
            'Trip 3 - Port Harcourt to Enugu',
          ];
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      appBarTitle: 'My Bookings',
      isLoading: _isLoading,
      hasError: _hasError,
      errorMessage: 'Failed to load bookings',
      onRetry: _loadData,
      body: _isEmpty
          ? EmptyStateWidget(
              title: 'No Bookings Yet',
              message: 'Start by booking your first trip!',
              actionLabel: 'Book Trip',
              onAction: () {},
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                return AppCard(
                  margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                  clickable: true,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tapped: ${_items[index]}')),
                    );
                  },
                  child: ListTile(
                    leading: const Icon(Icons.directions_bus),
                    title: Text(_items[index]),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                );
              },
            ),
    );
  }
}
