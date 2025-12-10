import 'package:go_router/go_router.dart';
import '../../features/auth/screens/dashboard_selection_screen.dart';
import '../../features/patients/screens/patient_list_screen.dart';
import '../../features/patients/screens/patient_form_screen.dart';
import '../../features/patients/screens/patient_detail_screen.dart';
import '../../features/visits/screens/visit_form_screen.dart';
import '../../features/visits/screens/visit_detail_screen.dart';
import '../../features/sync/screens/sync_screen.dart';
import '../../features/patient_portal/screens/patient_portal_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const DashboardSelectionScreen(),
      ),
      GoRoute(
        path: '/patients',
        builder: (context, state) => const PatientListScreen(),
      ),
      GoRoute(
        path: '/patient-portal',
        builder: (context, state) => const PatientPortalScreen(),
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
    ],
  );
}