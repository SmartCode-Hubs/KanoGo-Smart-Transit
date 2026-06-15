import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AmountSelector extends StatelessWidget {
  final int amount;
  final bool isSelected;
  final VoidCallback onTap;
  final String? label;

  const AmountSelector({
    super.key,
    required this.amount,
    required this.isSelected,
    required this.onTap,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryGreen.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppConstants.primaryGreen : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '₦$amount',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppConstants.primaryGreen : Colors.black,
              ),
            ),
            if (label != null) ...[
              const SizedBox(height: 2),
              Text(
                label!,
                style: TextStyle(
                  fontSize: 10,
                  color: isSelected ? AppConstants.primaryGreen : Colors.grey.shade600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AmountInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final double min;
  final double max;
  final ValueChanged<double>? onChanged;

  const AmountInputField({
    super.key,
    required this.controller,
    required this.label,
    this.min = 0,
    this.max = double.infinity,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            prefixText: '₦ ',
            hintText: 'Enter amount',
            suffixText: min > 0 ? 'Min: ₦$min' : null,
          ),
          onChanged: (value) {
            if (onChanged != null && value.isNotEmpty) {
              onChanged!(double.tryParse(value) ?? 0);
            }
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Amount is required';
            }
            final amount = double.tryParse(value);
            if (amount == null) {
              return 'Please enter a valid amount';
            }
            if (amount < min) {
              return 'Amount must be at least ₦$min';
            }
            if (amount > max) {
              return 'Amount cannot exceed ₦$max';
            }
            return null;
          },
        ),
      ],
    );
  }
}

class AmountSummaryCard extends StatelessWidget {
  final double amount;
  final String? label;
  final VoidCallback? onEdit;

  const AmountSummaryCard({
    super.key,
    required this.amount,
    this.label,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label ?? 'Total Amount',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '₦${amount.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryGreen,
                  ),
                ),
              ],
            ),
          ),
          if (onEdit != null)
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.grey),
              onPressed: onEdit,
            ),
        ],
      ),
    );
  }
}

class QuickAmountSelector extends StatelessWidget {
  final List<int> amounts;
  final int selectedAmount;
  final Function(int) onAmountSelected;
  final int? minAmount;
  final int? maxAmount;

  const QuickAmountSelector({
    super.key,
    required this.amounts,
    required this.selectedAmount,
    required this.onAmountSelected,
    this.minAmount,
    this.maxAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: amounts.map((amount) {
        final isDisabled = (minAmount != null && amount < minAmount!) ||
            (maxAmount != null && amount > maxAmount!);
        
        return InkWell(
          onTap: isDisabled ? null : () => onAmountSelected(amount),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isDisabled
                  ? Colors.grey.shade200
                  : selectedAmount == amount
                      ? AppConstants.primaryGreen
                      : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selectedAmount == amount
                    ? AppConstants.primaryGreen
                    : Colors.grey.shade300,
              ),
            ),
            child: Text(
              '₦$amount',
              style: TextStyle(
                color: isDisabled
                    ? Colors.grey.shade500
                    : selectedAmount == amount
                        ? Colors.white
                        : Colors.black,
                fontWeight: selectedAmount == amount
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}