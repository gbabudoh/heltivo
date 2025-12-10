import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/models/visit.dart';
import '../providers/visit_provider.dart';

class VisitDetailScreen extends StatefulWidget {
  final String visitId;

  const VisitDetailScreen({super.key, required this.visitId});

  @override
  State<VisitDetailScreen> createState() => _VisitDetailScreenState();
}

class _VisitDetailScreenState extends State<VisitDetailScreen> {
  Visit? _visit;

  @override
  void initState() {
    super.initState();
    _visit = context.read<VisitProvider>().getVisit(widget.visitId);
    if (_visit != null) {
      context.read<VisitProvider>().selectVisit(_visit);
    }
  }

  void _navigateBack() {
    try {
      if (mounted && _visit != null) {
        context.go('/patient/${_visit!.patientId}');
      } else if (mounted) {
        context.go('/patients');
      }
    } catch (e) {
      debugPrint('Navigation error: $e');
      if (mounted) {
        context.go('/patients');
      }
    }
  }

  void _navigateToEdit() {
    try {
      if (mounted && _visit != null) {
        context.go('/patient/${_visit!.patientId}/visit/${_visit!.id}/edit');
      }
    } catch (e) {
      debugPrint('Edit navigation error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_visit == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Visit Not Found')),
        body: const Center(
          child: Text('Visit not found'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Visit Details'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _navigateBack,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _navigateToEdit,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVisitHeader(),
            const SizedBox(height: 16),
            _buildVitalSignsCard(),
            const SizedBox(height: 16),
            _buildExaminationCard(),
            const SizedBox(height: 16),
            _buildAssessmentCard(),
            const SizedBox(height: 16),
            _buildDiagnosesSection(),
            const SizedBox(height: 16),
            _buildTreatmentsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildVisitHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.medical_services,
                  color: Theme.of(context).primaryColor,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _visit!.chiefComplaint,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        DateFormat('EEEE, MMMM dd, yyyy • HH:mm').format(_visit!.visitDate),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                ),
                if (!_visit!.isSynced)
                  Icon(
                    Icons.sync_disabled,
                    color: Colors.orange[600],
                  ),
              ],
            ),
            if (_visit!.historyOfPresentIllness != null && _visit!.historyOfPresentIllness!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'History of Present Illness',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(_visit!.historyOfPresentIllness!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVitalSignsCard() {
    final hasVitals = _visit!.temperature != null ||
        _visit!.heartRate != null ||
        _visit!.systolicBP != null ||
        _visit!.weight != null;

    if (!hasVitals) return const SizedBox.shrink();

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
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                if (_visit!.temperature != null)
                  _buildVitalChip('Temperature', '${_visit!.temperature}°C'),
                if (_visit!.heartRate != null)
                  _buildVitalChip('Heart Rate', '${_visit!.heartRate} bpm'),
                if (_visit!.systolicBP != null && _visit!.diastolicBP != null)
                  _buildVitalChip('Blood Pressure', '${_visit!.systolicBP}/${_visit!.diastolicBP} mmHg'),
                if (_visit!.weight != null)
                  _buildVitalChip('Weight', '${_visit!.weight} kg'),
                if (_visit!.height != null)
                  _buildVitalChip('Height', '${_visit!.height} cm'),
                if (_visit!.bmi != null)
                  _buildVitalChip('BMI', _visit!.bmi!.toStringAsFixed(1)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildExaminationCard() {
    if (_visit!.physicalExamination == null || _visit!.physicalExamination!.isEmpty) {
      return const SizedBox.shrink();
    }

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
            const SizedBox(height: 8),
            Text(_visit!.physicalExamination!),
          ],
        ),
      ),
    );
  }

  Widget _buildAssessmentCard() {
    final hasAssessment = (_visit!.assessment != null && _visit!.assessment!.isNotEmpty) ||
        (_visit!.plan != null && _visit!.plan!.isNotEmpty) ||
        (_visit!.notes != null && _visit!.notes!.isNotEmpty);

    if (!hasAssessment) return const SizedBox.shrink();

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
            if (_visit!.assessment != null && _visit!.assessment!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Assessment',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 4),
              Text(_visit!.assessment!),
            ],
            if (_visit!.plan != null && _visit!.plan!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Plan',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 4),
              Text(_visit!.plan!),
            ],
            if (_visit!.notes != null && _visit!.notes!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Notes',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 4),
              Text(_visit!.notes!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosesSection() {
    return Consumer<VisitProvider>(
      builder: (context, visitProvider, child) {
        if (visitProvider.visitDiagnoses.isEmpty) {
          return const SizedBox.shrink();
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Diagnoses',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                ...visitProvider.visitDiagnoses.map((diagnosis) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.local_hospital,
                        color: Theme.of(context).primaryColor,
                      ),
                      title: Text(diagnosis.diagnosisName),
                      subtitle: Text('${diagnosis.diagnosisCode} • ${diagnosis.type}'),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTreatmentsSection() {
    return Consumer<VisitProvider>(
      builder: (context, visitProvider, child) {
        if (visitProvider.visitTreatments.isEmpty) {
          return const SizedBox.shrink();
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Treatments',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                ...visitProvider.visitTreatments.map((treatment) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        treatment.type == 'medication' ? Icons.medication : Icons.healing,
                        color: Theme.of(context).primaryColor,
                      ),
                      title: Text(treatment.medicationName ?? treatment.procedureName ?? treatment.type),
                      subtitle: treatment.dosage != null
                          ? Text('${treatment.dosage} • ${treatment.frequency}')
                          : null,
                    )),
              ],
            ),
          ),
        );
      },
    );
  }
}