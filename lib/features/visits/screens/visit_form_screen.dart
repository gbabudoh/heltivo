import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../../core/models/visit.dart';
import '../providers/visit_provider.dart';

class VisitFormScreen extends StatefulWidget {
  final String patientId;
  final String? visitId;

  const VisitFormScreen({
    super.key,
    required this.patientId,
    this.visitId,
  });

  @override
  State<VisitFormScreen> createState() => _VisitFormScreenState();
}

class _VisitFormScreenState extends State<VisitFormScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  Visit? _existingVisit;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Defer provider access until after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadExistingVisit();
    });
  }

  void _loadExistingVisit() {
    if (widget.visitId != null && mounted) {
      try {
        _existingVisit = context.read<VisitProvider>().getVisit(widget.visitId!);
        if (mounted) {
          setState(() {});
        }
      } catch (e) {
        debugPrint('Error loading existing visit: $e');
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
          title: Text(_existingVisit == null ? 'New Visit' : 'Edit Visit'),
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
                      _buildVisitInfoSection(),
                      const SizedBox(height: 24),
                      _buildVitalSignsSection(),
                      const SizedBox(height: 24),
                      _buildExaminationSection(),
                      const SizedBox(height: 24),
                      _buildAssessmentSection(),
                      const SizedBox(height: 32),
                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
      );
    } catch (e) {
      debugPrint('Error building VisitFormScreen: $e');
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

  Widget _buildVisitInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Visit Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            FormBuilderDateTimePicker(
              name: 'visitDate',
              initialValue: _existingVisit?.visitDate ?? DateTime.now(),
              inputType: InputType.both,
              decoration: const InputDecoration(labelText: 'Visit Date & Time'),
              validator: FormBuilderValidators.required(),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'chiefComplaint',
              initialValue: _existingVisit?.chiefComplaint,
              decoration: const InputDecoration(labelText: 'Chief Complaint'),
              validator: FormBuilderValidators.required(),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'historyOfPresentIllness',
              initialValue: _existingVisit?.historyOfPresentIllness,
              decoration: const InputDecoration(labelText: 'History of Present Illness'),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalSignsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vital Signs',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FormBuilderTextField(
                    name: 'temperature',
                    initialValue: _existingVisit?.temperature?.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Temperature (°C)',
                      suffixText: '°C',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FormBuilderTextField(
                    name: 'heartRate',
                    initialValue: _existingVisit?.heartRate?.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Heart Rate',
                      suffixText: 'bpm',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FormBuilderTextField(
                    name: 'systolicBP',
                    initialValue: _existingVisit?.systolicBP?.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Systolic BP',
                      suffixText: 'mmHg',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FormBuilderTextField(
                    name: 'diastolicBP',
                    initialValue: _existingVisit?.diastolicBP?.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Diastolic BP',
                      suffixText: 'mmHg',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FormBuilderTextField(
                    name: 'weight',
                    initialValue: _existingVisit?.weight?.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Weight',
                      suffixText: 'kg',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FormBuilderTextField(
                    name: 'height',
                    initialValue: _existingVisit?.height?.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Height',
                      suffixText: 'cm',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExaminationSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Physical Examination',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'physicalExamination',
              initialValue: _existingVisit?.physicalExamination,
              decoration: const InputDecoration(labelText: 'Physical Examination Findings'),
              maxLines: 4,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssessmentSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Assessment & Plan',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'assessment',
              initialValue: _existingVisit?.assessment,
              decoration: const InputDecoration(labelText: 'Assessment/Diagnosis'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'plan',
              initialValue: _existingVisit?.plan,
              decoration: const InputDecoration(labelText: 'Treatment Plan'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'notes',
              initialValue: _existingVisit?.notes,
              decoration: const InputDecoration(labelText: 'Additional Notes'),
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
            onPressed: _saveVisit,
            child: Text(_existingVisit == null ? 'Create Visit' : 'Update Visit'),
          ),
        ),
      ],
    );
  }

  Future<void> _saveVisit() async {
    if (!_formKey.currentState!.saveAndValidate()) return;

    setState(() => _isLoading = true);

    try {
      final formData = _formKey.currentState!.value;
      final now = DateTime.now();

      final visit = Visit(
        _existingVisit?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        widget.patientId,
        formData['visitDate'],
        formData['chiefComplaint'],
        'current_provider', // This would come from user session
        'Dr. Provider', // This would come from user session
        _existingVisit?.createdAt ?? now,
        now,
        false,
        historyOfPresentIllness: formData['historyOfPresentIllness'],
        physicalExamination: formData['physicalExamination'],
        temperature: formData['temperature'] != null ? double.tryParse(formData['temperature']) : null,
        systolicBP: formData['systolicBP'] != null ? int.tryParse(formData['systolicBP']) : null,
        diastolicBP: formData['diastolicBP'] != null ? int.tryParse(formData['diastolicBP']) : null,
        heartRate: formData['heartRate'] != null ? int.tryParse(formData['heartRate']) : null,
        respiratoryRate: formData['respiratoryRate'] != null ? int.tryParse(formData['respiratoryRate']) : null,
        weight: formData['weight'] != null ? double.tryParse(formData['weight']) : null,
        height: formData['height'] != null ? double.tryParse(formData['height']) : null,
        assessment: formData['assessment'],
        plan: formData['plan'],
        notes: formData['notes'],
        syncId: _existingVisit?.syncId,
      );

      if (_existingVisit == null) {
        await context.read<VisitProvider>().createVisit(visit);
      } else {
        await context.read<VisitProvider>().updateVisit(visit);
      }

      _safeNavigateBack();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving visit: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}