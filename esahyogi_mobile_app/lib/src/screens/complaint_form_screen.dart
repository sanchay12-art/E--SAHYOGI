import 'package:flutter/material.dart';

import '../data/constants.dart';
import '../models/esahyogi_models.dart';
import '../services/esahyogi_api.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ComplaintFormScreen extends StatefulWidget {
  const ComplaintFormScreen({
    super.key,
    required this.api,
    required this.onOpenTracking,
  });

  final EsahyogiApi api;
  final void Function([String? trackingCode]) onOpenTracking;

  @override
  State<ComplaintFormScreen> createState() => _ComplaintFormScreenState();
}

class _ComplaintFormScreenState extends State<ComplaintFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _areaController = TextEditingController();
  final _locationController = TextEditingController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedState;
  String _selectedPriority = priorityOptions[1];
  String _selectedCategory = categoryOptions.first;
  String _selectedDepartment = departmentOptions.first;
  bool _isSubmitting = false;
  ComplaintSubmissionResult? _submissionResult;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _areaController.dispose();
    _locationController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submitComplaint() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    final draft = ComplaintDraft(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      state: _selectedState ?? '',
      city: _cityController.text.trim(),
      pincode: _pincodeController.text.trim(),
      area: _areaController.text.trim(),
      location: _locationController.text.trim(),
      title: _titleController.text.trim(),
      priority: _selectedPriority,
      category: _selectedCategory,
      department: _selectedDepartment,
      description: _descriptionController.text.trim(),
    );

    try {
      final result = await widget.api.submitComplaint(draft);
      if (!mounted) {
        return;
      }

      _formKey.currentState!.reset();
      _resetControllers();

      setState(() {
        _submissionResult = result;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Complaint submitted successfully. ID: ${result.code}'),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF8B1E3F),
          content: Text(error.toString()),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _resetControllers() {
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _cityController.clear();
    _pincodeController.clear();
    _areaController.clear();
    _locationController.clear();
    _titleController.clear();
    _descriptionController.clear();

    setState(() {
      _selectedState = null;
      _selectedPriority = priorityOptions[1];
      _selectedCategory = categoryOptions.first;
      _selectedDepartment = departmentOptions.first;
    });
  }

  String? _requiredText(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final trimmed = value.trim();
    if (!trimmed.contains('@') || !trimmed.contains('.')) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }

    final digits = value.trim();
    if (digits.length != 10 || int.tryParse(digits) == null) {
      return 'Phone number must be 10 digits';
    }

    return null;
  }

  String? _validatePincode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'PIN code is required';
    }

    final digits = value.trim();
    if (digits.length != 6 || int.tryParse(digits) == null) {
      return 'PIN code must be 6 digits';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
      children: [
        const ScreenHeader(
          eyebrow: 'Complaint workflow',
          title: 'Register a new complaint',
          subtitle:
              'This form matches the current Flask backend requirements so the Android app can submit directly to your existing system.',
        ),
        const SizedBox(height: 20),
        const NoticeCard(
          icon: Icons.info_outline,
          title: 'Mobile MVP scope',
          message:
              'All backend-required text fields are wired. File upload support can be added in the next iteration with a picker package.',
        ),
        const SizedBox(height: 20),
        Form(
          key: _formKey,
          child: Column(
            children: [
              const SectionHeading(
                title: 'Citizen details',
                subtitle: 'Required for routing and acknowledgement.',
              ),
              const SizedBox(height: 12),
              SurfaceCard(
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(labelText: 'Full name'),
                      validator: (value) => _requiredText(value, 'Full name'),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _emailController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _phoneController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      decoration: const InputDecoration(labelText: 'Phone number'),
                      validator: _validatePhone,
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedState,
                      decoration: const InputDecoration(labelText: 'State / UT'),
                      items: stateOptions
                          .map(
                            (state) => DropdownMenuItem<String>(
                              value: state,
                              child: Text(state),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedState = value;
                        });
                      },
                      validator: (value) =>
                          value == null || value.isEmpty ? 'State is required' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _cityController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(labelText: 'City'),
                      validator: (value) => _requiredText(value, 'City'),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _pincodeController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      decoration: const InputDecoration(labelText: 'PIN code'),
                      validator: _validatePincode,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _areaController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Area / locality',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _locationController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Landmark / exact location',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const SectionHeading(
                title: 'Complaint details',
                subtitle: 'These values are posted directly to the complaint API.',
              ),
              const SizedBox(height: 12),
              SurfaceCard(
                child: Column(
                  children: [
                    TextFormField(
                      controller: _titleController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(labelText: 'Complaint title'),
                      validator: (value) => _requiredText(value, 'Complaint title'),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedPriority,
                      decoration: const InputDecoration(labelText: 'Priority'),
                      items: priorityOptions
                          .map(
                            (priority) => DropdownMenuItem<String>(
                              value: priority,
                              child: Text(priority),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedPriority = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: categoryOptions
                          .map(
                            (category) => DropdownMenuItem<String>(
                              value: category,
                              child: Text(category),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedDepartment,
                      decoration: const InputDecoration(labelText: 'Department'),
                      items: departmentOptions
                          .map(
                            (department) => DropdownMenuItem<String>(
                              value: department,
                              child: Text(department),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedDepartment = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descriptionController,
                      minLines: 5,
                      maxLines: 7,
                      decoration: const InputDecoration(
                        labelText: 'Describe the issue',
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        final requiredMessage =
                            _requiredText(value, 'Complaint description');
                        if (requiredMessage != null) {
                          return requiredMessage;
                        }
                        if (value!.trim().length < 20) {
                          return 'Please add a little more detail';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _isSubmitting ? null : _submitComplaint,
                        icon: _isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.send_outlined),
                        label: Text(
                          _isSubmitting ? 'Submitting...' : 'Submit Complaint',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_submissionResult != null) ...[
          const SizedBox(height: 24),
          SurfaceCard(
            backgroundColor: const Color(0xFFF0FBF5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.check_circle, color: AppPalette.green),
                    SizedBox(width: 10),
                    Text(
                      'Complaint submitted',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppPalette.textStrong,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SelectableText(
                  _submissionResult!.code,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppPalette.navy,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _submissionResult!.message,
                  style: const TextStyle(
                    color: AppPalette.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () {
                        widget.onOpenTracking(_submissionResult!.code);
                      },
                      icon: const Icon(Icons.travel_explore),
                      label: const Text('Open tracker'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _submissionResult = null;
                        });
                      },
                      icon: const Icon(Icons.close),
                      label: const Text('Dismiss'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
