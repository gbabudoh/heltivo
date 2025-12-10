import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../core/models/patient.dart';
import '../providers/patient_provider.dart';

class PatientFormScreen extends StatefulWidget {
  final String? patientId;

  const PatientFormScreen({super.key, this.patientId});

  @override
  State<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends State<PatientFormScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  Patient? _existingPatient;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Defer provider access until after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadExistingPatient();
    });
  }

  void _loadExistingPatient() {
    if (widget.patientId != null && mounted) {
      try {
        _existingPatient = context.read<PatientProvider>().getPatient(widget.patientId!);
        if (mounted) {
          setState(() {});
        }
      } catch (e) {
        debugPrint('Error loading existing patient: $e');
      }
    }
  }

  void _safeNavigateBack() {
    debugPrint('Navigating back safely');
    try {
      // Unfocus any text fields first
      FocusScope.of(context).unfocus();
      
      // Simple navigation back
      if (mounted) {
        context.go('/patients');
      }
    } catch (e) {
      debugPrint('Navigation error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    try {
      return Scaffold(
        appBar: AppBar(
          title: Text(_existingPatient == null ? 'New Patient' : 'Edit Patient'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: FormBuilder(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildPersonalInfoSection(),
                      const SizedBox(height: 24),
                      _buildContactInfoSection(),
                      const SizedBox(height: 24),
                      _buildMedicalInfoSection(),
                      const SizedBox(height: 32),
                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
      );
    } catch (e) {
      debugPrint('Error building PatientFormScreen: $e');
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text('An error occurred loading the form'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _safeNavigateBack,
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildPersonalInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FormBuilderTextField(
                    name: 'firstName',
                    initialValue: _existingPatient?.firstName,
                    decoration: const InputDecoration(labelText: 'First Name'),
                    validator: FormBuilderValidators.required(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FormBuilderTextField(
                    name: 'lastName',
                    initialValue: _existingPatient?.lastName,
                    decoration: const InputDecoration(labelText: 'Last Name'),
                    validator: FormBuilderValidators.required(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FormBuilderDateTimePicker(
              name: 'dateOfBirth',
              initialValue: _existingPatient?.dateOfBirth,
              inputType: InputType.date,
              decoration: const InputDecoration(labelText: 'Date of Birth'),
              validator: FormBuilderValidators.required(),
            ),
            const SizedBox(height: 16),
            FormBuilderDropdown<String>(
              name: 'gender',
              initialValue: _existingPatient?.gender,
              decoration: const InputDecoration(labelText: 'Gender'),
              validator: FormBuilderValidators.required(),
              items: const [
                DropdownMenuItem(value: 'M', child: Text('Male')),
                DropdownMenuItem(value: 'F', child: Text('Female')),
                DropdownMenuItem(value: 'Other', child: Text('Other')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'phoneNumber',
              initialValue: _existingPatient?.phoneNumber,
              decoration: const InputDecoration(labelText: 'Phone Number'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'address',
              initialValue: _existingPatient?.address,
              decoration: const InputDecoration(labelText: 'Address'),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'emergencyContact',
              initialValue: _existingPatient?.emergencyContact,
              decoration: const InputDecoration(labelText: 'Emergency Contact Name'),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'emergencyContactPhone',
              initialValue: _existingPatient?.emergencyContactPhone,
              decoration: const InputDecoration(labelText: 'Emergency Contact Phone'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicalInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Medical Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            FormBuilderDropdown<String>(
              name: 'bloodType',
              initialValue: _existingPatient?.bloodType,
              decoration: const InputDecoration(labelText: 'Blood Type'),
              items: const [
                DropdownMenuItem(value: 'A+', child: Text('A+')),
                DropdownMenuItem(value: 'A-', child: Text('A-')),
                DropdownMenuItem(value: 'B+', child: Text('B+')),
                DropdownMenuItem(value: 'B-', child: Text('B-')),
                DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                DropdownMenuItem(value: 'O+', child: Text('O+')),
                DropdownMenuItem(value: 'O-', child: Text('O-')),
              ],
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'allergies',
              initialValue: _existingPatient?.allergies,
              decoration: const InputDecoration(labelText: 'Allergies'),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'chronicConditions',
              initialValue: _existingPatient?.chronicConditions,
              decoration: const InputDecoration(labelText: 'Chronic Conditions'),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _safeNavigateBack,
            child: const Text('Cancel'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _savePatient,
            child: Text(_existingPatient == null ? 'Create Patient' : 'Update Patient'),
          ),
        ),
      ],
    );
  }

  Future<void> _savePatient() async {
    if (!_formKey.currentState!.saveAndValidate()) return;

    setState(() => _isLoading = true);

    try {
      final formData = _formKey.currentState!.value;
      final now = DateTime.now();

      final patient = Patient(
        _existingPatient?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        formData['firstName'],
        formData['lastName'],
        formData['dateOfBirth'],
        formData['gender'],
        _existingPatient?.createdAt ?? now,
        now,
        false,
        phoneNumber: formData['phoneNumber'],
        address: formData['address'],
        emergencyContact: formData['emergencyContact'],
        emergencyContactPhone: formData['emergencyContactPhone'],
        bloodType: formData['bloodType'],
        allergies: formData['allergies'],
        chronicConditions: formData['chronicConditions'],
        syncId: _existingPatient?.syncId,
      );

      if (_existingPatient == null) {
        await context.read<PatientProvider>().createPatient(patient);
      } else {
        await context.read<PatientProvider>().updatePatient(patient);
      }

      _safeNavigateBack();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving patient: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}