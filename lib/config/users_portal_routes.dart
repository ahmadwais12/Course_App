import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:course_emis/users_portal/screens/home_page.dart';
import 'package:course_emis/users_portal/screens/otp_verification_screen.dart';
import 'package:course_emis/users_portal/screens/change_password_screen.dart';
import 'package:course_emis/users_portal/screens/settings_screen.dart';
import 'package:course_emis/users_portal/screens/dashboard_screen.dart';
import 'package:course_emis/users_portal/screens/mobile_home.dart';
import 'package:course_emis/users_portal/screens/our_story_screen.dart';
import 'package:course_emis/users_portal/screens/english_test_screen.dart';
import 'package:course_emis/users_portal/panels/student/student_panel_screen.dart';
import 'package:course_emis/users_portal/screens/student/student_screens.dart';
import 'package:course_emis/users_portal/panels/parent/parent_panel_screen.dart';
import 'package:course_emis/users_portal/screens/parent/parent_screens.dart';
import 'package:course_emis/users_portal/screens/schema_pages.dart';
import 'package:course_emis/users_portal/screens/finance/fees_portal_screen.dart';
import 'package:course_emis/users_portal/screens/notifications_screen.dart';
import 'package:course_emis/users_portal/screens/chat_screen.dart';
import 'package:course_emis/users_portal/screens/chat_conversation_screen.dart';
import 'package:course_emis/users_portal/screens/students_screen.dart';
import 'package:course_emis/users_portal/screens/payments_screen.dart';
import 'package:course_emis/users_portal/screens/books_screen.dart';
import 'package:course_emis/users_portal/screens/attendance_screen.dart';
import 'package:course_emis/users_portal/screens/call_screen.dart';
import 'package:course_emis/users_portal/screens/feature_hub_screen.dart';
import 'package:course_emis/users_portal/screens/programs_screen.dart';
import 'package:course_emis/users_portal/screens/enhanced_dashboard_screen.dart';

/// All student / guardian / public pages that lived in course_users.
List<GoRoute> buildUsersPortalRoutes() {
  return [
    GoRoute(path: '/users-app/otp-verification', name: 'users-app-otp-verification', builder: (context, state) => const OTPVerificationScreen()),
    GoRoute(path: '/users-app/change-password', name: 'users-app-change-password', builder: (context, state) => const ChangePasswordScreen()),
    GoRoute(path: '/users-app/home', name: 'users-app-home', builder: (context, state) => const HomePage()),
    GoRoute(path: '/users-app/mobile-home', name: 'users-app-mobile-home', builder: (context, state) => const MobileHome()),
    GoRoute(path: '/users-app/dashboard', name: 'users-app-dashboard', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/users-app/settings', name: 'users-app-settings', builder: (context, state) => const SettingsScreen()),
    GoRoute(path: '/users-app/student-panel', name: 'users-app-student-panel', builder: (context, state) => const StudentPanelScreen()),
    GoRoute(path: '/users-app/student-courses', name: 'users-app-student-courses', builder: (context, state) => const CoursesScreen()),
    GoRoute(path: '/users-app/courses', name: 'users-app-courses', builder: (context, state) => const CoursesScreen()),
    GoRoute(path: '/users-app/student-assignments', name: 'users-app-student-assignments', builder: (context, state) => const AssignmentsScreen()),
    GoRoute(path: '/users-app/assignments', name: 'users-app-assignments', builder: (context, state) => const AssignmentsScreen()),
    GoRoute(path: '/users-app/student-attendance', name: 'users-app-student-attendance', builder: (context, state) => const AttendanceScreenRealtime()),
    GoRoute(path: '/users-app/student-grades', name: 'users-app-student-grades', builder: (context, state) => const GradesScreenRealtime()),
    GoRoute(path: '/users-app/grades', name: 'users-app-grades', builder: (context, state) => const GradesScreenRealtime()),
    GoRoute(path: '/users-app/student-resources', name: 'users-app-student-resources', builder: (context, state) => const ResourcesScreenRealtime()),
    GoRoute(path: '/users-app/student-schedule', name: 'users-app-student-schedule', builder: (context, state) => const ScheduleScreenRealtime()),
    GoRoute(path: '/users-app/timetable', name: 'users-app-timetable', builder: (context, state) => const ScheduleScreenRealtime()),
    GoRoute(path: '/users-app/exams', name: 'users-app-exams', builder: (context, state) => const ExamsScreen()),
    GoRoute(path: '/users-app/results', name: 'users-app-results', builder: (context, state) => const ResultsScreen()),
    GoRoute(path: '/users-app/certificates', name: 'users-app-certificates', builder: (context, state) => const CertificatesScreen()),
    GoRoute(path: '/users-app/placement-test', name: 'users-app-placement-test', builder: (context, state) => const PlacementTestScreen()),
    GoRoute(path: '/users-app/academic-history', name: 'users-app-academic-history', builder: (context, state) => const AcademicHistoryScreen()),
    GoRoute(path: '/users-app/student-profile', name: 'users-app-student-profile', builder: (context, state) => const StudentProfileScreen()),
    GoRoute(path: '/users-app/library', name: 'users-app-library', builder: (context, state) => const StudentLibraryScreen()),
    GoRoute(path: '/users-app/student-notifications', name: 'users-app-student-notifications', builder: (context, state) => const StudentNotificationsScreen()),
    GoRoute(path: '/users-app/feedback', name: 'users-app-feedback', builder: (context, state) => const StudentFeedbackScreen()),
    GoRoute(path: '/users-app/study-materials', name: 'users-app-study-materials', builder: (context, state) => const StudyMaterialsScreen()),
    GoRoute(path: '/users-app/fee-details', name: 'users-app-fee-details', builder: (context, state) => const FeesPortalScreen(title: 'Fee Details')),
    GoRoute(path: '/users-app/help-support', name: 'users-app-help-support', builder: (context, state) => const HelpSupportScreen()),
    GoRoute(path: '/users-app/privacy-security', name: 'users-app-privacy-security', builder: (context, state) => const PrivacySecurityScreen()),
    GoRoute(path: '/users-app/achievements', name: 'users-app-achievements', builder: (context, state) => const AchievementsScreen()),
    GoRoute(path: '/users-app/parent-panel', name: 'users-app-parent-panel', builder: (context, state) => const ParentPanelScreen()),
    GoRoute(path: '/users-app/children-profile', name: 'users-app-children-profile', builder: (context, state) => const ChildrenProfileScreen()),
    GoRoute(path: '/users-app/fee-payment-history', name: 'users-app-fee-payment-history', builder: (context, state) => const FeesPortalScreen(title: 'Payment History', initialTabIndex: 2)),
    GoRoute(path: '/users-app/parent-teacher-meetings', name: 'users-app-parent-teacher-meetings', builder: (context, state) => const ParentTeacherMeetingsScreen()),
    GoRoute(path: '/users-app/school-calendar', name: 'users-app-school-calendar', builder: (context, state) => const SchoolCalendarScreen()),
    GoRoute(path: '/users-app/transport-tracking', name: 'users-app-transport-tracking', builder: (context, state) => const TransportTrackingScreen()),
    GoRoute(path: '/users-app/health-records', name: 'users-app-health-records', builder: (context, state) => const HealthRecordsScreen()),
    GoRoute(path: '/users-app/parent-leave-applications', name: 'users-app-parent-leave-applications', builder: (context, state) => const ParentLeaveApplicationsScreen()),
    GoRoute(path: '/users-app/parent-complaints', name: 'users-app-parent-complaints', builder: (context, state) => const ParentComplaintsScreen()),
    GoRoute(path: '/users-app/notice-board', name: 'users-app-notice-board', builder: (context, state) => const NoticeBoardScreen()),
    GoRoute(path: '/users-app/parent-profile', name: 'users-app-parent-profile', builder: (context, state) => const ParentProfileScreen()),
    GoRoute(path: '/users-app/emergency-contacts', name: 'users-app-emergency-contacts', builder: (context, state) => const EmergencyContactsScreen()),
    GoRoute(path: '/users-app/children-attendance', name: 'users-app-children-attendance', builder: (context, state) => const ChildrenAttendanceScreen()),
    GoRoute(path: '/users-app/report-cards', name: 'users-app-report-cards', builder: (context, state) => const ReportCardsScreen()),
    GoRoute(path: '/users-app/co-curricular-activities', name: 'users-app-co-curricular-activities', builder: (context, state) => const CoCurricularActivitiesScreen()),
    GoRoute(path: '/users-app/parent-settings', name: 'users-app-parent-settings', builder: (context, state) => const ParentSettingsScreen()),
    GoRoute(path: '/users-app/events-registration', name: 'users-app-events-registration', builder: (context, state) => const EventsRegistrationScreen()),
    GoRoute(path: '/users-app/course-detail/:id', name: 'users-app-course-detail', builder: (context, state) => CourseDetailScreen(courseId: state.pathParameters['id'] ?? '')),
    GoRoute(path: '/users-app/assignment-submission/:id', name: 'users-app-assignment-submission', builder: (context, state) => AssignmentSubmissionScreen(assignmentId: state.pathParameters['id'] ?? '')),
    GoRoute(path: '/users-app/student-timetable', name: 'users-app-student-timetable', builder: (context, state) => const TimetableViewScreen()),
    GoRoute(path: '/users-app/subject-progress', name: 'users-app-subject-progress', builder: (context, state) => const SubjectProgressScreen()),
    GoRoute(path: '/users-app/study-planner', name: 'users-app-study-planner', builder: (context, state) => const StudyPlannerScreen()),
    GoRoute(path: '/users-app/online-classes', name: 'users-app-online-classes', builder: (context, state) => const OnlineClassesScreen()),
    GoRoute(path: '/users-app/career-guidance', name: 'users-app-career-guidance', builder: (context, state) => const CareerGuidanceScreen()),
    GoRoute(path: '/users-app/scholarships', name: 'users-app-scholarships', builder: (context, state) => const ScholarshipScreen()),
    GoRoute(path: '/users-app/sports-activities', name: 'users-app-sports-activities', builder: (context, state) => const SportsActivitiesScreen()),
    GoRoute(path: '/users-app/mental-health', name: 'users-app-mental-health', builder: (context, state) => const MentalHealthScreen()),
    GoRoute(path: '/users-app/grades-detail', name: 'users-app-grades-detail', builder: (context, state) => const GradesDetailScreen()),
    GoRoute(path: '/users-app/discussion-forum', name: 'users-app-discussion-forum', builder: (context, state) => const DiscussionForumScreen()),
    GoRoute(path: '/users-app/project-management', name: 'users-app-project-management', builder: (context, state) => const ProjectManagementScreen()),
    GoRoute(path: '/users-app/internship-tracker', name: 'users-app-internship-tracker', builder: (context, state) => const InternshipTrackerScreen()),
    GoRoute(path: '/users-app/exchange-programs', name: 'users-app-exchange-programs', builder: (context, state) => const ExchangeProgramsScreen()),
    GoRoute(path: '/users-app/student-clubs', name: 'users-app-student-clubs', builder: (context, state) => const StudentClubsScreen()),
    GoRoute(path: '/users-app/campus-map', name: 'users-app-campus-map', builder: (context, state) => const CampusMapScreen()),
    GoRoute(path: '/users-app/student-marketplace', name: 'users-app-student-marketplace', builder: (context, state) => const StudentMarketplaceScreen()),
    GoRoute(path: '/users-app/exam-preparation', name: 'users-app-exam-preparation', builder: (context, state) => const ExamPreparationScreen()),
    GoRoute(path: '/users-app/tutoring', name: 'users-app-tutoring', builder: (context, state) => const TutoringScreen()),
    GoRoute(path: '/users-app/wellness', name: 'users-app-wellness', builder: (context, state) => const WellnessScreen()),
    GoRoute(path: '/users-app/lost-and-found', name: 'users-app-lost-and-found', builder: (context, state) => const LostAndFoundScreen()),
    GoRoute(path: '/users-app/canteen', name: 'users-app-canteen', builder: (context, state) => const CanteenScreen()),
    GoRoute(path: '/users-app/attendance-calendar', name: 'users-app-attendance-calendar', builder: (context, state) => const AttendanceCalendarScreen()),
    GoRoute(path: '/users-app/student-id', name: 'users-app-student-id', builder: (context, state) => const StudentIdScreen()),
    GoRoute(path: '/users-app/notification-preferences', name: 'users-app-notification-preferences', builder: (context, state) => const NotificationPreferencesScreen()),
    GoRoute(path: '/users-app/notifications', name: 'users-app-notifications', builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/users-app/messages', name: 'users-app-messages', builder: (context, state) => const MessagesHubScreen()),
    GoRoute(
      path: '/users-app/chat',
      name: 'users-app-chat',
      builder: (context, state) => const ChatScreen(),
      routes: [
        GoRoute(
          path: ':id',
          name: 'users-app-chat-conversation',
          builder: (context, state) => ChatConversationScreen(chatId: state.pathParameters['id'] ?? ''),
        ),
      ],
    ),
    GoRoute(path: '/users-app/profile', name: 'users-app-profile', builder: (context, state) => const StudentProfileScreen()),
    GoRoute(path: '/users-app/digital-library', name: 'users-app-digital-library', builder: (context, state) => const DigitalLibraryScreen()),
    GoRoute(path: '/users-app/student-documents', name: 'users-app-student-documents', builder: (context, state) => const StudentDocumentsScreen()),
    GoRoute(path: '/users-app/student-leaves', name: 'users-app-student-leaves', builder: (context, state) => const StudentLeaveScreen()),
    GoRoute(path: '/users-app/invoices', name: 'users-app-invoices', builder: (context, state) => const FeesPortalScreen(title: 'Invoices', initialTabIndex: 1)),
    GoRoute(path: '/users-app/about-emis', name: 'users-app-about-emis', builder: (context, state) => const AboutEmisScreen()),
    GoRoute(path: '/users-app/lms', name: 'users-app-lms', builder: (context, state) => const StudyMaterialsScreen()),
    GoRoute(path: '/users-app/my-schedule', name: 'users-app-my-schedule', builder: (context, state) => const TimetableViewScreen()),
    GoRoute(path: '/users-app/parent-messaging', name: 'users-app-parent-messaging', builder: (context, state) => const ParentMessagingScreen()),
    GoRoute(path: '/users-app/performance-tracking', name: 'users-app-performance-tracking', builder: (context, state) => const PerformanceTrackingScreen()),
    GoRoute(path: '/users-app/parent-volunteer', name: 'users-app-parent-volunteer', builder: (context, state) => const ParentVolunteerScreen()),
    GoRoute(path: '/users-app/parent-documents', name: 'users-app-parent-documents', builder: (context, state) => const ParentDocumentsScreen()),
    GoRoute(path: '/users-app/school-gallery', name: 'users-app-school-gallery', builder: (context, state) => const SchoolGalleryScreen()),
    GoRoute(path: '/users-app/parent-alumni', name: 'users-app-parent-alumni', builder: (context, state) => const ParentAlumniScreen()),
    GoRoute(path: '/users-app/parent-feedback', name: 'users-app-parent-feedback', builder: (context, state) => const ParentFeedbackScreen()),
    GoRoute(path: '/users-app/students', name: 'users-app-students', builder: (context, state) => const StudentsScreen()),
    GoRoute(path: '/users-app/payments', name: 'users-app-payments', builder: (context, state) => const PaymentsScreen()),
    GoRoute(path: '/users-app/books', name: 'users-app-books', builder: (context, state) => const BooksScreen()),
    GoRoute(path: '/users-app/attendance', name: 'users-app-attendance', builder: (context, state) => const AttendanceScreen()),
    GoRoute(path: '/users-app/our-story', name: 'users-app-our-story', builder: (context, state) => const OurStoryScreen()),
    GoRoute(path: '/users-app/english-test', name: 'users-app-english-test', builder: (context, state) => const EnglishTestScreen()),
    GoRoute(path: '/users-app/call', name: 'users-app-call', builder: (context, state) => const CallScreen(callData: {}, isIncoming: false)),
    GoRoute(path: '/users-app/feature-hub', name: 'users-app-feature-hub', builder: (context, state) => const FeatureHubScreen(title: 'Feature Hub', subtitle: 'Student and guardian tools', icon: Icons.apps, color: Color(0xFF88B6FF), highlights: ['Courses', 'Attendance', 'Fees'])),
    GoRoute(path: '/users-app/programs', name: 'users-app-programs', builder: (context, state) => const ProgramsScreen()),
    GoRoute(path: '/users-app/enhanced-dashboard', name: 'users-app-enhanced-dashboard', builder: (context, state) => const EnhancedDashboardScreen()),
  ];
}
