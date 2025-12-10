import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/patient.dart';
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
        appBar: AppBar(title: const Text('Patient Not Found')),
        body: const Center(
          child: Text('Patient not found'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_patient!.fullName),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (mounted) {
              context.go('/patients');
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              context.go('/patient/${widget.patientId}/edit');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPatientInfoCard(),
            const SizedBox(height: 16),
            _buildVisitsSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.go('/patient/${widget.patientId}/visit/new');
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildPatientInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Theme.of(context).primaryColor,
                  child: Text(
                    _patient!.firstName.isNotEmpty ? _patient!.firstName[0].toUpperCase() : '?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _patient!.fullName,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        'Age: ${_patient!.age} • ${_patient!.gender}',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ),
                ),
                if (!_patient!.isSynced)
                  Icon(
                    Icons.sync_disabled,
                    color: Colors.orange[600],
                  ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Phone', _patient!.phoneNumber),
            _buildInfoRow('Address', _patient!.address),
            _buildInfoRow('Blood Type', _patient!.bloodType),
            _buildInfoRow('Emergency Contact', _patient!.emergencyContact),
            _buildInfoRow('Emergency Phone', _patient!.emergencyContactPhone),
            if (_patient!.allergies != null && _patient!.allergies!.isNotEmpty)
              _buildInfoRow('Allergies', _patient!.allergies),
            if (_patient!.chronicConditions != null && _patient!.chronicConditions!.isNotEmpty)
              _buildInfoRow('Chronic Conditions', _patient!.chronicConditions),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Visit History',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            TextButton.icon(
              onPressed: () {
                context.go('/patient/${widget.patientId}/visit/new');
              },
              icon: const Icon(Icons.add),
              label: const Text('New Visit'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Consumer<VisitProvider>(
          builder: (context, visitProvider, child) {
            if (visitProvider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (visitProvider.visits.isEmpty) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.medical_services_outlined,
                          size: 48,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No visits recorded',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add the first visit to start building medical history',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[500],
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: visitProvider.visits.length,
              itemBuilder: (context, index) {
                final visit = visitProvider.visits[index];
                return VisitCard(
                  visit: visit,
                  onTap: () {
                    context.go('/visit/${visit.id}');
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }
}