import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/responsive_utils.dart';
import '../utils/constants.dart';

/// Professional form field with validation and custom styling
class CustomFormField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? initialValue;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final int maxLines;
  final int minLines;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final bool obscureText;
  final bool readOnly;
  final EdgeInsets contentPadding;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final Function(String)? onChanged;
  final String? errorText;
  final bool showCounter;
  final double borderRadius;

  const CustomFormField({
    super.key,
    this.label,
    this.hint,
    this.initialValue,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.maxLines = 1,
    this.minLines = 1,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.obscureText = false,
    this.readOnly = false,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 14,
    ),
    this.labelStyle,
    this.hintStyle,
    this.fillColor,
    this.onChanged,
    this.errorText,
    this.showCounter = false,
    this.borderRadius = 12,
  });

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  late FocusNode _focusNode;
  late bool _obscured;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _obscured = widget.obscureText;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style:
                widget.labelStyle ??
                const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        TextFormField(
          controller: widget.controller,
          initialValue: widget.initialValue,
          focusNode: _focusNode,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          maxLines: _obscured ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          textCapitalization: widget.textCapitalization,
          inputFormatters: widget.inputFormatters,
          obscureText: _obscured,
          readOnly: widget.readOnly,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            hintText: widget.hint,
            filled: true,
            fillColor: widget.fillColor ?? Colors.grey.shade100,
            contentPadding: widget.contentPadding,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: const BorderSide(
                color: AppConstants.primaryGreen,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            errorText: widget.errorText,
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: _focusNode.hasFocus
                        ? AppConstants.primaryGreen
                        : Colors.grey,
                    size: 20,
                  )
                : null,
            suffixIcon: widget.suffixIcon != null || widget.obscureText
                ? Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: widget.suffixIcon != null
                          ? widget.onSuffixIconPressed
                          : () {
                              setState(() {
                                _obscured = !_obscured;
                              });
                            },
                      child: Icon(
                        widget.obscureText
                            ? (_obscured
                                  ? Icons.visibility_off
                                  : Icons.visibility)
                            : widget.suffixIcon,
                        color: Colors.grey.shade600,
                        size: 20,
                      ),
                    ),
                  )
                : null,
            counterText: widget.showCounter ? null : '',
            hintStyle:
                widget.hintStyle ??
                TextStyle(color: Colors.grey.shade500, fontSize: 14),
          ),
        ),
      ],
    );
  }
}

/// Form field validators
class FormValidators {
  static String? requiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain an uppercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain a number';
    }
    return null;
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[^\d]'), ''))) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? minLengthValidator(String? value, int length) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (value.length < length) {
      return 'Must be at least $length characters';
    }
    return null;
  }

  static String? maxLengthValidator(String? value, int length) {
    if (value != null && value.length > length) {
      return 'Cannot exceed $length characters';
    }
    return null;
  }

  static String? passwordMatchValidator(
    String? value,
    String? confirmPassword,
  ) {
    if (value != confirmPassword) {
      return 'Passwords do not match';
    }
    return null;
  }
}

/// Professional dropdown/picker field
class CustomDropdownField<T> extends StatefulWidget {
  final String? label;
  final T? initialValue;
  final List<DropdownMenuItem<T>> items;
  final Function(T?)? onChanged;
  final String? hint;
  final FormFieldValidator<T>? validator;
  final IconData? prefixIcon;
  final bool isExpanded;

  const CustomDropdownField({
    super.key,
    this.label,
    this.initialValue,
    required this.items,
    this.onChanged,
    this.hint,
    this.validator,
    this.prefixIcon,
    this.isExpanded = true,
  });

  @override
  State<CustomDropdownField<T>> createState() => _CustomDropdownFieldState<T>();
}

class _CustomDropdownFieldState<T> extends State<CustomDropdownField<T>> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: DropdownButtonFormField<T>(
            initialValue: widget.initialValue,
            items: widget.items,
            onChanged: widget.onChanged,
            validator: widget.validator,
            isExpanded: widget.isExpanded,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade100,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              border: InputBorder.none,
              prefixIcon: widget.prefixIcon != null
                  ? Icon(
                      widget.prefixIcon,
                      color: AppConstants.primaryGreen,
                      size: 20,
                    )
                  : null,
              hint: Text(
                widget.hint ?? 'Select an option',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ],
    );
  }
}

/// Date/Time picker field
class DateTimePickerField extends StatefulWidget {
  final String? label;
  final DateTime? initialValue;
  final Function(DateTime?)? onChanged;
  final String? hint;
  final bool allowPastDates;
  final FormFieldValidator<DateTime>? validator;

  const DateTimePickerField({
    super.key,
    this.label,
    this.initialValue,
    this.onChanged,
    this.hint,
    this.allowPastDates = false,
    this.validator,
  });

  @override
  State<DateTimePickerField> createState() => _DateTimePickerFieldState();
}

class _DateTimePickerFieldState extends State<DateTimePickerField> {
  DateTime? _selectedDate;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialValue;
    if (_selectedDate != null) {
      _controller.text =
          '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomFormField(
      label: widget.label,
      controller: _controller,
      hint: widget.hint,
      readOnly: true,
      prefixIcon: Icons.calendar_today,
      validator: (value) {
        if (widget.validator == null) {
          return null;
        }
        final parsed = DateTime.tryParse(value ?? '');
        return widget.validator!(parsed);
      },
      onChanged: (_) async {
        final selectedDate = await showDatePicker(
          context: context,
          initialDate: _selectedDate ?? DateTime.now(),
          firstDate: widget.allowPastDates ? DateTime(1900) : DateTime.now(),
          lastDate: DateTime(2100),
        );

        if (selectedDate != null) {
          setState(() {
            _selectedDate = selectedDate;
            _controller.text =
                '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';
          });
          widget.onChanged?.call(selectedDate);
        }
      },
    );
  }
}
