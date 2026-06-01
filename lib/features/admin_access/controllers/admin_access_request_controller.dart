import 'package:flutter/material.dart';

import '../models/admin_access_request_model.dart';

class AdminAccessRequestController extends ChangeNotifier {
  AdminAccessRequestController();

  final formKey = GlobalKey<FormState>();
  final organizationNameController = TextEditingController();
  final officialEmailController = TextEditingController();
  final contactNameController = TextEditingController();
  final phoneNumberController = TextEditingController();

  final List<String> organizationTypes = const ['College', 'Company'];

  String selectedOrganizationType = 'College';
  bool isLoading = false;

  String? validateRequired(String? value, String fieldName) {
    final text = value?.trim() ?? '';

    if (text.isEmpty) {
      return 'Enter $fieldName';
    }

    if (text.length < 3) {
      return '$fieldName must be at least 3 characters';
    }

    return null;
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Enter official email';
    }

    final isValidEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    if (!isValidEmail) {
      return 'Enter a valid official email';
    }

    return null;
  }

  String? validatePhone(String? value) {
    final phone = value?.trim() ?? '';

    if (phone.isEmpty) {
      return 'Enter phone number';
    }

    final digitsOnly = RegExp(r'^\+?[0-9]{8,15}$').hasMatch(phone);
    if (!digitsOnly) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  void updateOrganizationType(String? value) {
    if (value == null) {
      return;
    }

    selectedOrganizationType = value;
    notifyListeners();
  }

  Future<AdminAccessRequestModel?> submitRequest() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return null;
    }

    _setLoading(true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    _setLoading(false);

    return AdminAccessRequestModel(
      organizationType: selectedOrganizationType,
      organizationName: organizationNameController.text.trim(),
      officialEmail: officialEmailController.text.trim(),
      contactName: contactNameController.text.trim(),
      phoneNumber: phoneNumberController.text.trim(),
    );
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    organizationNameController.dispose();
    officialEmailController.dispose();
    contactNameController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }
}
