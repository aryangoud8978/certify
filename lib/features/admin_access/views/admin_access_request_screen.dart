import 'package:flutter/material.dart';

import '../controllers/admin_access_request_controller.dart';
import 'widgets/admin_access_text_field.dart';

class AdminAccessRequestScreen extends StatefulWidget {
  const AdminAccessRequestScreen({super.key});

  @override
  State<AdminAccessRequestScreen> createState() =>
      _AdminAccessRequestScreenState();
}

class _AdminAccessRequestScreenState extends State<AdminAccessRequestScreen> {
  late final AdminAccessRequestController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AdminAccessRequestController()
      ..addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onControllerChanged)
      ..dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    setState(() {});
  }

  Future<void> _submitRequest() async {
    final request = await _controller.submitRequest();
    if (!mounted || request == null) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${request.organizationType} access request submitted for ${request.organizationName}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _AdminAccessHeader(),
                  const SizedBox(height: 24),
                  const _ApprovalNotice(),
                  const SizedBox(height: 22),
                  Form(
                    key: _controller.formKey,
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: _controller.selectedOrganizationType,
                          items: _controller.organizationTypes.map((type) {
                            return DropdownMenuItem<String>(
                              value: type,
                              child: Text(type),
                            );
                          }).toList(),
                          onChanged: _controller.isLoading
                              ? null
                              : _controller.updateOrganizationType,
                          decoration: const InputDecoration(
                            labelText: 'Organization type',
                            prefixIcon: Icon(Icons.business_outlined),
                          ),
                        ),
                        const SizedBox(height: 16),
                        AdminAccessTextField(
                          controller: _controller.organizationNameController,
                          label: 'Organization name',
                          hintText: 'Enter college or company name',
                          prefixIcon: Icons.apartment_outlined,
                          textInputAction: TextInputAction.next,
                          validator: (value) => _controller.validateRequired(
                            value,
                            'organization name',
                          ),
                        ),
                        const SizedBox(height: 16),
                        AdminAccessTextField(
                          controller: _controller.officialEmailController,
                          label: 'Official email',
                          hintText: 'admin@organization.com',
                          prefixIcon: Icons.alternate_email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: _controller.validateEmail,
                        ),
                        const SizedBox(height: 16),
                        AdminAccessTextField(
                          controller: _controller.contactNameController,
                          label: 'Contact person',
                          hintText: 'Enter responsible person name',
                          prefixIcon: Icons.person_outline,
                          textInputAction: TextInputAction.next,
                          validator: (value) => _controller.validateRequired(
                            value,
                            'contact person',
                          ),
                        ),
                        const SizedBox(height: 16),
                        AdminAccessTextField(
                          controller: _controller.phoneNumberController,
                          label: 'Phone number',
                          hintText: '+919876543210',
                          prefixIcon: Icons.call_outlined,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          validator: _controller.validatePhone,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  FilledButton.icon(
                    onPressed: _controller.isLoading ? null : _submitRequest,
                    icon: _controller.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : const Icon(Icons.send_outlined),
                    label: const Text('Submit request'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminAccessHeader extends StatelessWidget {
  const _AdminAccessHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFF0F766E),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.admin_panel_settings_outlined,
            color: Colors.white,
            size: 34,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Request admin access',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: const Color(0xFF0F172A),
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'College and company accounts are approved before they can use Certify',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: const Color(0xFF64748B),
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _ApprovalNotice extends StatelessWidget {
  const _ApprovalNotice();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.security_outlined, color: Color(0xFFD97706)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'This request will stay pending until a super admin verifies the organization.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF92400E),
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
