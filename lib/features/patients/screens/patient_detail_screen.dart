import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/patient.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/patient_provider.dart';
import '../../visits/providers/visit_provider.dart';
import '../../visits/widgets/visit_card.dart';

class PatientDetailScreen extends StatefulWidget {
  final String patientId;

  const PatientDetailScreen({super.key, required this.patientId});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  Patient? _patient;

  @override
  void initState() {
    super.initState();
    _loadPatientData();
  }

  void _loadPatientData() {
    _patient = context.read<PatientProvider>().getPatient(widget.patientId);
    if (_patient != null) {
      context.read<VisitProvider>().loadPatientVisits(widget.patientId);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_patient == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/patients'),
          ),
          title: const Text('Patient Not Found'),
        ),
        body: const Center(child: Text('Patient not found')),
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
                  _buildQuickInfo(context),
                  const SizedBox(height: 16),
                  _buildContactCard(context),
                  const SizedBox(height: 16),
                  _buildMedicalInfoCard(context),
                  const SizedBox(height: 16),
                  _buildVisitsSection(context),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.go('/patient/${widget.patientId}/visit/new');
        },
        icon: const Icon(Icons.add),
        label: const Text('New Visit'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppTheme.primaryColor,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
        ),
        onPressed: () => context.go('/patients'),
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
          onPressed: () {
            context.go('/patient/${widget.patientId}/edit');
          },
        ),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.primaryColor, AppTheme.primaryLight],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                _buildAvatarSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              _patient!.firstName.isNotEmpty
                  ? _patient!.firstName[0].toUpperCase()
                  : '?',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _patient!.fullName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        _buildPatientMeta(),
      ],
    );
  }

  Widget _buildPatientMeta() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Age: ${_patient!.age}',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14),
        ),
        _buildDot(),
        Text(
          _patient!.gender,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14),
        ),
        if (!_patient!.isSynced) ...[
          const SizedBox(width: 12),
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
                Text('Pending Sync', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDot() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 4,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildQuickInfo(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickInfoCard(
            icon: Icons.water_drop,
            label: 'Blood Type',
            value: _patient!.bloodType ?? 'N/A',
            color: AppTheme.errorColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _QuickInfoCard(
            icon: Icons.calendar_today,
            label: 'DOB',
            value: '${_patient!.dateOfBirth.day}/${_patient!.dateOfBirth.month}/${_patient!.dateOfBirth.year}',
            color: AppTheme.secondaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard(BuildContext context) {
    final items = <Widget>[];
    if (_patient!.phoneNumber != null && _patient!.phoneNumber!.isNotEmpty) {
      items.add(_InfoRow(icon: Icons.phone, label: 'Phone', value: _patient!.phoneNumber!));
    }
    if (_patient!.address != null && _patient!.address!.isNotEmpty) {
      items.add(_InfoRow(icon: Icons.location_on, label: 'Address', value: _patient!.address!));
    }
    if (_patient!.emergencyContact != null && _patient!.emergencyContact!.isNotEmpty) {
      items.add(_InfoRow(icon: Icons.emergency, label: 'Emergency Contact', value: _patient!.emergencyContact!));
    }
    if (_patient!.emergencyContactPhone != null && _patient!.emergencyContactPhone!.isNotEmpty) {
      items.add(_InfoRow(icon: Icons.phone_callback, label: 'Emergency Phone', value: _patient!.emergencyContactPhone!));
    }
    if (items.isEmpty) return const SizedBox.shrink();
    return _SectionCard(title: 'Contact Information', icon: Icons.contact_phone, children: items);
  }

  Widget _buildMedicalInfoCard(BuildContext context) {
    final items = <Widget>[];
    if (_patient!.allergies != null && _patient!.allergies!.isNotEmpty) {
      items.add(_InfoRow(icon: Icons.warning_amber, label: 'Allergies', value: _patient!.allergies!, valueColor: AppTheme.errorColor));
    }
    if (_patient!.chronicConditions != null && _patient!.chronicConditions!.isNotEmpty) {
      items.add(_InfoRow(icon: Icons.healing, label: 'Chronic Conditions', value: _patient!.chronicConditions!));
    }
    if (items.isEmpty) return const SizedBox.shrink();
    return _SectionCard(title: 'Medical Information', icon: Icons.medical_information, children: items);
  }

  Widget _buildVisitsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Visit History', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
            TextButton.icon(onPressed: () => context.go('/patient/${widget.patientId}/visit/new'), icon: const Icon(Icons.add, size: 18), label: const Text('Add Visit')),
          ],
        ),
        const SizedBox(height: 8),
        Consumer<VisitProvider>(
          builder: (context, visitProvider, child) {
            if (visitProvider.isLoading) return const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()));
            if (visitProvider.visits.isEmpty) return _buildEmptyVisits(context);
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: visitProvider.visits.length,
              itemBuilder: (context, index) {
                final visit = visitProvider.visits[index];
                return VisitCard(visit: visit, onTap: () => context.go('/visit/${visit.id}'));
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildEmptyVisits(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.primaryColor.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(Icons.medical_services_outlined, size: 40, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 16),
          Text('No visits recorded', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          Text('Add the first visit to start building medical history', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _QuickInfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _QuickInfoCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SectionCard({required this.title, required this.icon, required this.children});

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
            child: Row(children: [Icon(icon, color: AppTheme.primaryColor, size: 20), const SizedBox(width: 8), Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.textPrimary))]),
          ),
          const Divider(height: 1),
          Padding(padding: const EdgeInsets.all(16), child: Column(children: children)),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({required this.icon, required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppTheme.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                const SizedBox(height: 2),
                Text(value, style: TextStyle(color: valueColor ?? AppTheme.textPrimary, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
