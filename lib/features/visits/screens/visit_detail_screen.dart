import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/models/visit.dart';
import '../../../core/theme/app_theme.dart';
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
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/patients'),
          ),
          title: const Text('Visit Not Found'),
        ),
        body: const Center(child: Text('Visit not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildVitalSignsCard(),
                  const SizedBox(height: 16),
                  _buildExaminationCard(),
                  const SizedBox(height: 16),
                  _buildAssessmentCard(),
                  const SizedBox(height: 16),
                  _buildDiagnosesSection(),
                  const SizedBox(height: 16),
                  _buildTreatmentsSection(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      backgroundColor: AppTheme.secondaryColor,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
        ),
        onPressed: _navigateBack,
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.edit, color: Colors.white, size: 20),
          ),
          onPressed: _navigateToEdit,
        ),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.secondaryColor, AppTheme.secondaryColor.withValues(alpha: 0.8)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.medical_services, color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _visit!.chiefComplaint,
                              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 14, color: Colors.white70),
                                const SizedBox(width: 4),
                                Text(
                                  DateFormat('EEEE, MMMM dd, yyyy • HH:mm').format(_visit!.visitDate),
                                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (!_visit!.isSynced)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.warningColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.sync, size: 12, color: Colors.white),
                              SizedBox(width: 4),
                              Text('Pending', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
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

    return _SectionCard(
      title: 'Vital Signs',
      icon: Icons.monitor_heart,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          if (_visit!.temperature != null)
            _VitalChip(icon: Icons.thermostat, label: 'Temperature', value: '${_visit!.temperature}°C'),
          if (_visit!.heartRate != null)
            _VitalChip(icon: Icons.favorite, label: 'Heart Rate', value: '${_visit!.heartRate} bpm'),
          if (_visit!.systolicBP != null && _visit!.diastolicBP != null)
            _VitalChip(icon: Icons.speed, label: 'Blood Pressure', value: '${_visit!.systolicBP}/${_visit!.diastolicBP} mmHg'),
          if (_visit!.weight != null)
            _VitalChip(icon: Icons.monitor_weight, label: 'Weight', value: '${_visit!.weight} kg'),
          if (_visit!.height != null)
            _VitalChip(icon: Icons.height, label: 'Height', value: '${_visit!.height} cm'),
          if (_visit!.bmi != null)
            _VitalChip(icon: Icons.accessibility, label: 'BMI', value: _visit!.bmi!.toStringAsFixed(1)),
        ],
      ),
    );
  }

  Widget _buildExaminationCard() {
    if (_visit!.physicalExamination == null || _visit!.physicalExamination!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _SectionCard(
      title: 'Physical Examination',
      icon: Icons.medical_information,
      child: Text(_visit!.physicalExamination!, style: TextStyle(color: AppTheme.textPrimary, height: 1.5)),
    );
  }

  Widget _buildAssessmentCard() {
    final hasAssessment = (_visit!.assessment != null && _visit!.assessment!.isNotEmpty) ||
        (_visit!.plan != null && _visit!.plan!.isNotEmpty) ||
        (_visit!.notes != null && _visit!.notes!.isNotEmpty) ||
        (_visit!.historyOfPresentIllness != null && _visit!.historyOfPresentIllness!.isNotEmpty);

    if (!hasAssessment) return const SizedBox.shrink();

    return _SectionCard(
      title: 'Assessment & Plan',
      icon: Icons.assignment,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_visit!.historyOfPresentIllness != null && _visit!.historyOfPresentIllness!.isNotEmpty)
            _SubSection(title: 'History of Present Illness', content: _visit!.historyOfPresentIllness!),
          if (_visit!.assessment != null && _visit!.assessment!.isNotEmpty)
            _SubSection(title: 'Assessment', content: _visit!.assessment!),
          if (_visit!.plan != null && _visit!.plan!.isNotEmpty)
            _SubSection(title: 'Plan', content: _visit!.plan!),
          if (_visit!.notes != null && _visit!.notes!.isNotEmpty)
            _SubSection(title: 'Notes', content: _visit!.notes!),
        ],
      ),
    );
  }

  Widget _buildDiagnosesSection() {
    return Consumer<VisitProvider>(
      builder: (context, visitProvider, child) {
        if (visitProvider.visitDiagnoses.isEmpty) return const SizedBox.shrink();

        return _SectionCard(
          title: 'Diagnoses',
          icon: Icons.local_hospital,
          child: Column(
            children: visitProvider.visitDiagnoses.map((diagnosis) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.local_hospital, color: AppTheme.primaryColor, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(diagnosis.diagnosisName, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 2),
                        Text('${diagnosis.diagnosisCode} • ${diagnosis.type}', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            )).toList(),
          ),
        );
      },
    );
  }

  Widget _buildTreatmentsSection() {
    return Consumer<VisitProvider>(
      builder: (context, visitProvider, child) {
        if (visitProvider.visitTreatments.isEmpty) return const SizedBox.shrink();

        return _SectionCard(
          title: 'Treatments',
          icon: Icons.medication,
          child: Column(
            children: visitProvider.visitTreatments.map((treatment) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.accentColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      treatment.type == 'medication' ? Icons.medication : Icons.healing,
                      color: AppTheme.accentColor,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          treatment.medicationName ?? treatment.procedureName ?? treatment.type,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        if (treatment.dosage != null) ...[
                          const SizedBox(height: 2),
                          Text('${treatment.dosage} • ${treatment.frequency}', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            )).toList(),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({required this.title, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(icon, color: AppTheme.primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    );
  }
}

class _VitalChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _VitalChip({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppTheme.primaryColor),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SubSection extends StatelessWidget {
  final String title;
  final String content;

  const _SubSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.primaryColor, fontSize: 13)),
          const SizedBox(height: 6),
          Text(content, style: TextStyle(color: AppTheme.textPrimary, height: 1.5)),
        ],
      ),
    );
  }
}
