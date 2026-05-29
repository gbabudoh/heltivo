import 'package:go_router/go_router.dart';
import '../../features/auth/screens/dashboard_selection_screen.dart';
import '../../features/dashboard/screens/provider_dashboard_screen.dart';
import '../../features/patients/screens/patient_list_screen.dart';
import '../../features/patients/screens/patient_form_screen.dart';
import '../../features/patients/screens/patient_detail_screen.dart';
import '../../features/visits/screens/visit_form_screen.dart';
import '../../features/visits/screens/visit_detail_screen.dart';
import '../../features/sync/screens/sync_screen.dart';
import '../../features/patient_portal/screens/patient_portal_screen.dart';
import '../../features/patient_portal/screens/health_records_screen.dart';
import '../../features/patient_portal/screens/appointments_screen.dart';
import '../../features/patient_portal/screens/medications_screen.dart';
import '../../features/patient_portal/screens/patient_profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Auth & Dashboard Selection
      GoRoute(
        path: '/',
        builder: (context, state) => const DashboardSelectionScreen(),
      ),
      
      // Provider Dashboard Routes
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const ProviderDashboardScreen(),
      ),
      GoRoute(
        path: '/patients',
        builder: (context, state) => const PatientListScreen(),
      ),
      GoRoute(
        path: '/patient/new',
        builder: (context, state) => const PatientFormScreen(),
      ),
      GoRoute(
        path: '/patient/:id',
        builder: (context, state) {
          final patientId = state.pathParameters['id']!;
          return PatientDetailScreen(patientId: patientId);
        },
      ),
      GoRoute(
        path: '/patient/:id/edit',
        builder: (context, state) {
          final patientId = state.pathParameters['id']!;
          return PatientFormScreen(patientId: patientId);
        },
      ),
      GoRoute(
        path: '/patient/:patientId/visit/new',
        builder: (context, state) {
          final patientId = state.pathParameters['patientId']!;
          return VisitFormScreen(patientId: patientId);
        },
      ),
      GoRoute(
        path: '/patient/:patientId/visit/:visitId/edit',
        builder: (context, state) {
          final patientId = state.pathParameters['patientId']!;
          final visitId = state.pathParameters['visitId']!;
          return VisitFormScreen(patientId: patientId, visitId: visitId);
        },
      ),
      GoRoute(
        path: '/visit/:id',
        builder: (context, state) {
          final visitId = state.pathParameters['id']!;
          return VisitDetailScreen(visitId: visitId);
        },
      ),
      GoRoute(
        path: '/sync',
        builder: (context, state) => const SyncScreen(),
      ),
      
      // Patient Portal Routes
      GoRoute(
        path: '/patient-portal',
        builder: (context, state) => const PatientPortalScreen(),
      ),
      GoRoute(
        path: '/portal/records',
        builder: (context, state) => const HealthRecordsScreen(),
      ),
      GoRoute(
        path: '/portal/appointments',
        builder: (context, state) => const AppointmentsScreen(),
      ),
      GoRoute(
        path: '/portal/medications',
        builder: (context, state) => const MedicationsScreen(),
      ),
      GoRoute(
        path: '/portal/profile',
        builder: (context, state) => const PatientProfileScreen(),
      ),
    ],
  );
}
