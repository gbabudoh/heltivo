import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/patient_portal_provider.dart';

class HealthRecordsScreen extends StatelessWidget {
  const HealthRecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/patient-portal'),
        ),
        title: const Text(
          'Health Records',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<PatientPortalProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return DefaultTabController(
            length: 3,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: TabBar(
                    labelColor: AppTheme.primaryColor,
                    unselectedLabelColor: AppTheme.textSecondary,
                    indicatorColor: AppTheme.primaryColor,
                    tabs: const [
                      Tab(text: 'Visits'),
                      Tab(text: 'Diagnoses'),
                      Tab(text: 'Summary'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _VisitsTab(provider: provider),
                      _DiagnosesTab(provider: provider),
                      _SummaryTab(provider: provider),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _VisitsTab extends StatelessWidget {
  final PatientPortalProvider provider;

  const _VisitsTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.visits.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.medical_services_outlined,
        title: 'No visit records',
        subtitle: 'Your medical visits will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.visits.length,
      itemBuilder: (context, index) {
        final visit = provider.visits[index];
        return _VisitCard(visit: visit);
      },
    );
  }
}

class _VisitCard extends StatelessWidget {
  final dynamic visit;

  const _VisitCard({required this.visit});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.medical_services, color: AppTheme.primaryColor, size: 24),
        ),
        title: Text(
          visit.chiefComplaint,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            DateFormat('MMMM dd, yyyy').format(visit.visitDate),
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
          ),
        ),
        children: [
          const Divider(),
          const SizedBox(height: 8),
          if (visit.providerName != null)
            _DetailRow(label: 'Provider', value: visit.providerName),
          if (visit.assessment != null && visit.assessment!.isNotEmpty)
            _DetailRow(label: 'Assessment', value: visit.assessment!),
          if (visit.plan != null && visit.plan!.isNotEmpty)
            _DetailRow(label: 'Plan', value: visit.plan!),
          const SizedBox(height: 8),
          if (_hasVitals(visit)) ...[
            Text(
              'Vital Signs',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryColor,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (visit.temperature != null)
                  _VitalChip(label: 'Temp', value: '${visit.temperature}°C'),
                if (visit.heartRate != null)
                  _VitalChip(label: 'HR', value: '${visit.heartRate} bpm'),
                if (visit.systolicBP != null && visit.diastolicBP != null)
                  _VitalChip(label: 'BP', value: '${visit.systolicBP}/${visit.diastolicBP}'),
                if (visit.weight != null)
                  _VitalChip(label: 'Weight', value: '${visit.weight} kg'),
              ],
            ),
          ],
        ],
      ),
    );
  }

  bool _hasVitals(dynamic visit) {
    return visit.temperature != null ||
        visit.heartRate != null ||
        visit.systolicBP != null ||
        visit.weight != null;
  }
}

class _DiagnosesTab extends StatelessWidget {
  final PatientPortalProvider provider;

  const _DiagnosesTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.diagnoses.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.local_hospital_outlined,
        title: 'No diagnoses recorded',
        subtitle: 'Your diagnoses will appear here',
      );
    }

    // Group diagnoses by status
    final activeDiagnoses = provider.diagnoses.where((d) => d.status == 'active').toList();
    final chronicDiagnoses = provider.diagnoses.where((d) => d.status == 'chronic').toList();
    final resolvedDiagnoses = provider.diagnoses.where((d) => d.status == 'resolved').toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (activeDiagnoses.isNotEmpty) ...[
          _SectionHeader(title: 'Active', count: activeDiagnoses.length, color: AppTheme.warningColor),
          ...activeDiagnoses.map((d) => _DiagnosisCard(diagnosis: d)),
          const SizedBox(height: 16),
        ],
        if (chronicDiagnoses.isNotEmpty) ...[
          _SectionHeader(title: 'Chronic', count: chronicDiagnoses.length, color: AppTheme.secondaryColor),
          ...chronicDiagnoses.map((d) => _DiagnosisCard(diagnosis: d)),
          const SizedBox(height: 16),
        ],
        if (resolvedDiagnoses.isNotEmpty) ...[
          _SectionHeader(title: 'Resolved', count: resolvedDiagnoses.length, color: AppTheme.successColor),
          ...resolvedDiagnoses.map((d) => _DiagnosisCard(diagnosis: d)),
        ],
      ],
    );
  }
}

class _DiagnosisCard extends StatelessWidget {
  final dynamic diagnosis;

  const _DiagnosisCard({required this.diagnosis});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getStatusColor(diagnosis.status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.local_hospital,
              color: _getStatusColor(diagnosis.status),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  diagnosis.diagnosisName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  'Code: ${diagnosis.diagnosisCode} • ${diagnosis.type}',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(diagnosis.status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              diagnosis.status.toUpperCase(),
              style: TextStyle(
                color: _getStatusColor(diagnosis.status),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return AppTheme.warningColor;
      case 'chronic':
        return AppTheme.secondaryColor;
      case 'resolved':
        return AppTheme.successColor;
      default:
        return AppTheme.textSecondary;
    }
  }
}

class _SummaryTab extends StatelessWidget {
  final PatientPortalProvider provider;

  const _SummaryTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final patient = provider.linkedPatient;

    if (patient == null) {
      return _buildEmptyState(
        context,
        icon: Icons.person_outline,
        title: 'No patient data',
        subtitle: 'Your health summary will appear here',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SummaryCard(
          title: 'Personal Information',
          icon: Icons.person,
          children: [
            _SummaryRow(label: 'Name', value: patient.fullName),
            _SummaryRow(label: 'Age', value: '${patient.age} years'),
            _SummaryRow(label: 'Gender', value: patient.gender),
            _SummaryRow(label: 'Date of Birth', value: DateFormat('MMMM dd, yyyy').format(patient.dateOfBirth)),
          ],
        ),
        const SizedBox(height: 16),
        _SummaryCard(
          title: 'Medical Information',
          icon: Icons.medical_information,
          children: [
            _SummaryRow(label: 'Blood Type', value: patient.bloodType ?? 'Not recorded'),
            _SummaryRow(label: 'Allergies', value: patient.allergies ?? 'None recorded'),
            _SummaryRow(label: 'Chronic Conditions', value: patient.chronicConditions ?? 'None recorded'),
          ],
        ),
        const SizedBox(height: 16),
        _SummaryCard(
          title: 'Contact Information',
          icon: Icons.contact_phone,
          children: [
            _SummaryRow(label: 'Phone', value: patient.phoneNumber ?? 'Not recorded'),
            _SummaryRow(label: 'Address', value: patient.address ?? 'Not recorded'),
            _SummaryRow(label: 'Emergency Contact', value: patient.emergencyContact ?? 'Not recorded'),
            _SummaryRow(label: 'Emergency Phone', value: patient.emergencyContactPhone ?? 'Not recorded'),
          ],
        ),
        const SizedBox(height: 16),
        _SummaryCard(
          title: 'Statistics',
          icon: Icons.analytics,
          children: [
            _SummaryRow(label: 'Total Visits', value: provider.visits.length.toString()),
            _SummaryRow(label: 'Active Diagnoses', value: provider.diagnoses.where((d) => d.status == 'active').length.toString()),
            _SummaryRow(label: 'Current Medications', value: provider.activeMedications.length.toString()),
          ],
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SummaryCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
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
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final Color color;

  const _SectionHeader({
    required this.title,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _VitalChip extends StatelessWidget {
  final String label;
  final String value;

  const _VitalChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

Widget _buildEmptyState(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppTheme.primaryColor, size: 48),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(color: AppTheme.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
