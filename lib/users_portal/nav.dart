import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Screen Imports - ONLY for Student, Parent & Home
import 'package:course_emis/users_portal/screens/splash_screen.dart';
import 'package:course_emis/users_portal/screens/home_page.dart';
import 'package:course_emis/users_portal/screens/onboarding_screen.dart';
import 'package:course_emis/users_portal/screens/login_screen.dart';
import 'package:course_emis/users_portal/screens/signup_screen.dart';
import 'package:course_emis/users_portal/screens/forgot_password_screen.dart';
import 'package:course_emis/users_portal/screens/otp_verification_screen.dart';
import 'package:course_emis/users_portal/screens/change_password_screen.dart';
import 'package:course_emis/users_portal/screens/settings_screen.dart';
import 'package:course_emis/users_portal/screens/dashboard_screen.dart';
import 'package:course_emis/users_portal/screens/mobile_home.dart';
import 'package:course_emis/users_portal/screens/our_story_screen.dart';
import 'package:course_emis/users_portal/screens/english_test_screen.dart';

// Student Panel
import 'package:course_emis/users_portal/panels/student/student_panel_screen.dart';
import 'package:course_emis/users_portal/screens/student/student_screens.dart';

// Parent Panel
import 'package:course_emis/users_portal/panels/parent/parent_panel_screen.dart';
import 'package:course_emis/users_portal/screens/parent/parent_screens.dart';

// Schema-backed pages
import 'package:course_emis/users_portal/screens/schema_pages.dart';

// Fee portal (student + parent)
import 'package:course_emis/users_portal/screens/finance/fees_portal_screen.dart';
import 'package:course_emis/users_portal/screens/notifications_screen.dart';
import 'package:course_emis/users_portal/screens/chat_screen.dart';
import 'package:course_emis/users_portal/screens/chat_conversation_screen.dart';

// Common Screens
import 'package:course_emis/users_portal/screens/students_screen.dart';
import 'package:course_emis/users_portal/screens/payments_screen.dart';
import 'package:course_emis/users_portal/screens/books_screen.dart';
import 'package:course_emis/users_portal/screens/attendance_screen.dart';

// App Routes Constants
class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/users-app/otp-verification';
  static const String changePassword = '/users-app/change-password';
  static const String home = '/users-app/home';
  static const String settings = '/users-app/settings';
  static const String dashboard = '/users-app/dashboard';
  static const String mobileHome = '/users-app/mobile-home';

  // Student Panel
  static const String studentPanel = '/users-app/student-panel';
  static const String studentCourses = '/users-app/student-courses';
  static const String studentAssignments = '/users-app/student-assignments';
  static const String studentAttendance = '/users-app/student-attendance';
  static const String studentGrades = '/users-app/student-grades';
  static const String studentResources = '/users-app/student-resources';
  static const String studentSchedule = '/users-app/student-schedule';

  // New Student Pages
  static const String exams = '/users-app/exams';
  static const String results = '/users-app/results';
  static const String certificates = '/users-app/certificates';
  static const String placementTest = '/users-app/placement-test';
  static const String academicHistory = '/users-app/academic-history';
  static const String studentProfile = '/users-app/student-profile';
  static const String library = '/users-app/library';
  static const String studentNotifications = '/users-app/student-notifications';
  static const String feedback = '/users-app/feedback';
  static const String studyMaterials = '/users-app/study-materials';
  static const String feeDetails = '/users-app/fee-details';
  static const String helpSupport = '/users-app/help-support';
  static const String privacySecurity = '/users-app/privacy-security';
  static const String achievements = '/users-app/achievements';

  // Parent Panel
  static const String parentPanel = '/users-app/parent-panel';
  static const String childrenProfile = '/users-app/children-profile';
  static const String feePaymentHistory = '/users-app/fee-payment-history';
  static const String parentTeacherMeetings = '/users-app/parent-teacher-meetings';
  static const String schoolCalendar = '/users-app/school-calendar';
  static const String transportTracking = '/users-app/transport-tracking';
  static const String healthRecords = '/users-app/health-records';
  static const String parentLeaveApplications = '/users-app/parent-leave-applications';
  static const String parentComplaints = '/users-app/parent-complaints';
  static const String noticeBoard = '/users-app/notice-board';
  static const String parentProfile = '/users-app/parent-profile';
  static const String emergencyContacts = '/users-app/emergency-contacts';
  static const String childrenAttendance = '/users-app/children-attendance';
  static const String reportCards = '/users-app/report-cards';
  static const String coCurricularActivities = '/users-app/co-curricular-activities';
  static const String parentSettings = '/users-app/parent-settings';
  static const String eventsRegistration = '/users-app/events-registration';

  // Student Part 2
  static const String courseDetail = '/users-app/course-detail';
  static const String assignmentSubmission = '/users-app/assignment-submission';
  static const String studentTimetable = '/users-app/student-timetable';
  static const String subjectProgress = '/users-app/subject-progress';
  static const String studyPlanner = '/users-app/study-planner';
  static const String onlineClasses = '/users-app/online-classes';
  static const String careerGuidance = '/users-app/career-guidance';
  static const String scholarships = '/users-app/scholarships';
  static const String sportsActivities = '/users-app/sports-activities';
  static const String mentalHealth = '/users-app/mental-health';

  // Student Part 3
  static const String gradesDetail = '/users-app/grades-detail';
  static const String discussionForum = '/users-app/discussion-forum';
  static const String projectManagement = '/users-app/project-management';
  static const String internshipTracker = '/users-app/internship-tracker';
  static const String exchangePrograms = '/users-app/exchange-programs';
  static const String studentClubs = '/users-app/student-clubs';
  static const String campusMap = '/users-app/campus-map';
  static const String studentMarketplace = '/users-app/student-marketplace';

  // Student Part 4
  static const String examPreparation = '/users-app/exam-preparation';
  static const String tutoring = '/users-app/tutoring';
  static const String wellness = '/users-app/wellness';
  static const String lostAndFound = '/users-app/lost-and-found';
  static const String canteen = '/users-app/canteen';
  static const String attendanceCalendar = '/users-app/attendance-calendar';
  static const String studentId = '/users-app/student-id';
  static const String notifPreferences = '/users-app/notification-preferences';

  // Schema-backed pages
  static const String notifications = '/users-app/notifications';
  static const String messages = '/users-app/messages';
  static const String chat = '/users-app/chat';
  static const String profile = '/users-app/profile';
  static const String digitalLibrary = '/users-app/digital-library';
  static const String studentDocuments = '/users-app/student-documents';
  static const String studentLeaves = '/users-app/student-leaves';
  static const String invoices = '/users-app/invoices';
  static const String aboutEmis = '/users-app/about-emis';
  static const String lms = '/users-app/lms';
  static const String mySchedule = '/users-app/my-schedule';

  // Parent Part 3
  static const String parentMessaging = '/users-app/parent-messaging';
  static const String performanceTracking = '/users-app/performance-tracking';
  static const String parentVolunteer = '/users-app/parent-volunteer';
  static const String parentDocuments = '/users-app/parent-documents';
  static const String schoolGallery = '/users-app/school-gallery';
  static const String parentAlumni = '/users-app/parent-alumni';
  static const String parentFeedback = '/users-app/parent-feedback';

  // Common
  static const String payments = '/users-app/payments';
  static const String attendance = '/users-app/attendance';
  static const String grades = '/users-app/grades';
  static const String courses = '/users-app/courses';
  static const String assignments = '/users-app/assignments';
  static const String timetable = '/users-app/timetable';
  static const String students = '/users-app/students';
  static const String books = '/users-app/books';
  static const String ourStory = '/users-app/our-story';
  static const String englishTest = '/users-app/english-test';
}

// Demo Mode Provider
final isDemoModeProvider = StateProvider<bool>((ref) => false);
final rootNavigatorKey = GlobalKey<NavigatorState>();

// Router Provider
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final session = Supabase.instance.client.auth.currentSession;
      final isDemoMode = ref.read(isDemoModeProvider);
      final isAuth = session != null || isDemoMode;
      final isAuthRoute = state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.signup;
      final isOnboarding = state.matchedLocation == AppRoutes.onboarding;
      final isHome = state.matchedLocation == AppRoutes.home;
      final isSplash = state.matchedLocation == AppRoutes.splash;

      // If it's splash screen, let it handle its own logic
      if (isSplash) return null;

      if (!isAuth &&
          !isAuthRoute &&
          !isOnboarding &&
          !isHome &&
          state.matchedLocation != '/forgot-password') {
        return AppRoutes.login;
      }

      // Handle authenticated user redirects
      if (session != null && isAuthRoute) {
        final user = Supabase.instance.client.auth.currentUser;
        final role = user?.userMetadata?['role']?.toString().toLowerCase();

        // Student Panel
        if (role == 'student') return AppRoutes.studentPanel;

        // Parent Panel
        if (role == 'parent') return AppRoutes.parentPanel;

        // Default to home
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.otpVerification,
        name: 'otp-verification',
        builder: (context, state) => const OTPVerificationScreen(),
      ),
      GoRoute(
        path: AppRoutes.changePassword,
        name: 'change-password',
        builder: (context, state) => const ChangePasswordScreen(),
      ),

      // Main Routes
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.mobileHome,
        name: 'mobile-home',
        builder: (context, state) => const MobileHome(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),



      // Student Panel Routes
      GoRoute(
        path: AppRoutes.studentPanel,
        name: 'student-panel',
        builder: (context, state) => const StudentPanelScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentCourses,
        name: 'student-courses',
        builder: (context, state) => const CoursesScreen(),
      ),
      GoRoute(
        path: AppRoutes.courses,
        name: 'courses',
        builder: (context, state) => const CoursesScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentAssignments,
        name: 'student-assignments',
        builder: (context, state) => const AssignmentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.assignments,
        name: 'assignments',
        builder: (context, state) => const AssignmentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentAttendance,
        name: 'student-attendance',
        builder: (context, state) => const AttendanceScreenRealtime(),
      ),
      GoRoute(
        path: AppRoutes.studentGrades,
        name: 'student-grades',
        builder: (context, state) => const GradesScreenRealtime(),
      ),
      GoRoute(
        path: AppRoutes.grades,
        name: 'grades',
        builder: (context, state) => const GradesScreenRealtime(),
      ),
      GoRoute(
        path: AppRoutes.studentResources,
        name: 'student-resources',
        builder: (context, state) => const ResourcesScreenRealtime(),
      ),
      GoRoute(
        path: AppRoutes.studentSchedule,
        name: 'student-schedule',
        builder: (context, state) => const ScheduleScreenRealtime(),
      ),
      GoRoute(
        path: AppRoutes.timetable,
        name: 'timetable',
        builder: (context, state) => const ScheduleScreenRealtime(),
      ),

      // New Student Routes
      GoRoute(
        path: AppRoutes.exams,
        name: 'exams',
        builder: (context, state) => const ExamsScreen(),
      ),
      GoRoute(
        path: AppRoutes.results,
        name: 'results',
        builder: (context, state) => const ResultsScreen(),
      ),
      GoRoute(
        path: AppRoutes.certificates,
        name: 'certificates',
        builder: (context, state) => const CertificatesScreen(),
      ),
      GoRoute(
        path: AppRoutes.placementTest,
        name: 'placement-test',
        builder: (context, state) => const PlacementTestScreen(),
      ),
      GoRoute(
        path: AppRoutes.academicHistory,
        name: 'academic-history',
        builder: (context, state) => const AcademicHistoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentProfile,
        name: 'student-profile',
        builder: (context, state) => const StudentProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.library,
        name: 'library',
        builder: (context, state) => const StudentLibraryScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentNotifications,
        name: 'student-notifications',
        builder: (context, state) => const StudentNotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.feedback,
        name: 'feedback',
        builder: (context, state) => const StudentFeedbackScreen(),
      ),
      GoRoute(
        path: AppRoutes.studyMaterials,
        name: 'study-materials',
        builder: (context, state) => const StudyMaterialsScreen(),
      ),
      GoRoute(
        path: AppRoutes.feeDetails,
        name: 'fee-details',
        builder: (context, state) =>
            const FeesPortalScreen(title: 'Fee Details'),
      ),
      GoRoute(
        path: AppRoutes.helpSupport,
        name: 'help-support',
        builder: (context, state) => const HelpSupportScreen(),
      ),
      GoRoute(
        path: AppRoutes.privacySecurity,
        name: 'privacy-security',
        builder: (context, state) => const PrivacySecurityScreen(),
      ),
      GoRoute(
        path: AppRoutes.achievements,
        name: 'achievements',
        builder: (context, state) => const AchievementsScreen(),
      ),

      // Parent Panel Routes
      GoRoute(
        path: AppRoutes.parentPanel,
        name: 'parent-panel',
        builder: (context, state) => const ParentPanelScreen(),
      ),
      GoRoute(
        path: AppRoutes.childrenProfile,
        name: 'children-profile',
        builder: (context, state) => const ChildrenProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.feePaymentHistory,
        name: 'fee-payment-history',
        builder: (context, state) => const FeesPortalScreen(
            title: 'Payment History', initialTabIndex: 2),
      ),
      GoRoute(
        path: AppRoutes.parentTeacherMeetings,
        name: 'parent-teacher-meetings',
        builder: (context, state) => const ParentTeacherMeetingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.schoolCalendar,
        name: 'school-calendar',
        builder: (context, state) => const SchoolCalendarScreen(),
      ),
      GoRoute(
        path: AppRoutes.transportTracking,
        name: 'transport-tracking',
        builder: (context, state) => const TransportTrackingScreen(),
      ),
      GoRoute(
        path: AppRoutes.healthRecords,
        name: 'health-records',
        builder: (context, state) => const HealthRecordsScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentLeaveApplications,
        name: 'parent-leave-applications',
        builder: (context, state) => const ParentLeaveApplicationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentComplaints,
        name: 'parent-complaints',
        builder: (context, state) => const ParentComplaintsScreen(),
      ),
      GoRoute(
        path: AppRoutes.noticeBoard,
        name: 'notice-board',
        builder: (context, state) => const NoticeBoardScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentProfile,
        name: 'parent-profile',
        builder: (context, state) => const ParentProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.emergencyContacts,
        name: 'emergency-contacts',
        builder: (context, state) => const EmergencyContactsScreen(),
      ),
      GoRoute(
        path: AppRoutes.childrenAttendance,
        name: 'children-attendance',
        builder: (context, state) => const ChildrenAttendanceScreen(),
      ),
      GoRoute(
        path: AppRoutes.reportCards,
        name: 'report-cards',
        builder: (context, state) => const ReportCardsScreen(),
      ),
      GoRoute(
        path: AppRoutes.coCurricularActivities,
        name: 'co-curricular-activities',
        builder: (context, state) => const CoCurricularActivitiesScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentSettings,
        name: 'parent-settings',
        builder: (context, state) => const ParentSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.eventsRegistration,
        name: 'events-registration',
        builder: (context, state) => const EventsRegistrationScreen(),
      ),

      // Student Part 2 Routes
      GoRoute(
        path: '${AppRoutes.courseDetail}/:id',
        name: 'course-detail',
        builder: (context, state) =>
            CourseDetailScreen(courseId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '${AppRoutes.assignmentSubmission}/:id',
        name: 'assignment-submission',
        builder: (context, state) => AssignmentSubmissionScreen(
            assignmentId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: AppRoutes.studentTimetable,
        name: 'student-timetable',
        builder: (context, state) => const TimetableViewScreen(),
      ),
      GoRoute(
        path: AppRoutes.subjectProgress,
        name: 'subject-progress',
        builder: (context, state) => const SubjectProgressScreen(),
      ),
      GoRoute(
        path: AppRoutes.studyPlanner,
        name: 'study-planner',
        builder: (context, state) => const StudyPlannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.onlineClasses,
        name: 'online-classes',
        builder: (context, state) => const OnlineClassesScreen(),
      ),
      GoRoute(
        path: AppRoutes.careerGuidance,
        name: 'career-guidance',
        builder: (context, state) => const CareerGuidanceScreen(),
      ),
      GoRoute(
        path: AppRoutes.scholarships,
        name: 'scholarships',
        builder: (context, state) => const ScholarshipScreen(),
      ),
      GoRoute(
        path: AppRoutes.sportsActivities,
        name: 'sports-activities',
        builder: (context, state) => const SportsActivitiesScreen(),
      ),
      GoRoute(
        path: AppRoutes.mentalHealth,
        name: 'mental-health',
        builder: (context, state) => const MentalHealthScreen(),
      ),

      // Student Part 3 Routes
      GoRoute(
        path: AppRoutes.gradesDetail,
        name: 'grades-detail',
        builder: (context, state) => const GradesDetailScreen(),
      ),
      GoRoute(
        path: AppRoutes.discussionForum,
        name: 'discussion-forum',
        builder: (context, state) => const DiscussionForumScreen(),
      ),
      GoRoute(
        path: AppRoutes.projectManagement,
        name: 'project-management',
        builder: (context, state) => const ProjectManagementScreen(),
      ),
      GoRoute(
        path: AppRoutes.internshipTracker,
        name: 'internship-tracker',
        builder: (context, state) => const InternshipTrackerScreen(),
      ),
      GoRoute(
        path: AppRoutes.exchangePrograms,
        name: 'exchange-programs',
        builder: (context, state) => const ExchangeProgramsScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentClubs,
        name: 'student-clubs',
        builder: (context, state) => const StudentClubsScreen(),
      ),
      GoRoute(
        path: AppRoutes.campusMap,
        name: 'campus-map',
        builder: (context, state) => const CampusMapScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentMarketplace,
        name: 'student-marketplace',
        builder: (context, state) => const StudentMarketplaceScreen(),
      ),

      // Student Part 4 Routes
      GoRoute(
        path: AppRoutes.examPreparation,
        name: 'exam-preparation',
        builder: (context, state) => const ExamPreparationScreen(),
      ),
      GoRoute(
        path: AppRoutes.tutoring,
        name: 'tutoring',
        builder: (context, state) => const TutoringScreen(),
      ),
      GoRoute(
        path: AppRoutes.wellness,
        name: 'wellness',
        builder: (context, state) => const WellnessScreen(),
      ),
      GoRoute(
        path: AppRoutes.lostAndFound,
        name: 'lost-and-found',
        builder: (context, state) => const LostAndFoundScreen(),
      ),
      GoRoute(
        path: AppRoutes.canteen,
        name: 'canteen',
        builder: (context, state) => const CanteenScreen(),
      ),
      GoRoute(
        path: AppRoutes.attendanceCalendar,
        name: 'attendance-calendar',
        builder: (context, state) => const AttendanceCalendarScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentId,
        name: 'student-id',
        builder: (context, state) => const StudentIdScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifPreferences,
        name: 'notification-preferences',
        builder: (context, state) => const NotificationPreferencesScreen(),
      ),

      // Schema-backed & communication routes
      GoRoute(
        path: AppRoutes.notifications,
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.messages,
        name: 'messages',
        builder: (context, state) => const MessagesHubScreen(),
      ),
      GoRoute(
        path: AppRoutes.chat,
        name: 'chat',
        builder: (context, state) => const ChatScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'chat-conversation',
            builder: (context, state) => ChatConversationScreen(
              chatId: state.pathParameters['id'] ?? '',
            ),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: 'profile',
        builder: (context, state) => const StudentProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.digitalLibrary,
        name: 'digital-library',
        builder: (context, state) => const DigitalLibraryScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentDocuments,
        name: 'student-documents',
        builder: (context, state) => const StudentDocumentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.studentLeaves,
        name: 'student-leaves',
        builder: (context, state) => const StudentLeaveScreen(),
      ),
      GoRoute(
        path: AppRoutes.invoices,
        name: 'invoices',
        builder: (context, state) =>
            const FeesPortalScreen(title: 'Invoices', initialTabIndex: 1),
      ),
      GoRoute(
        path: AppRoutes.aboutEmis,
        name: 'about-emis',
        builder: (context, state) => const AboutEmisScreen(),
      ),
      GoRoute(
        path: AppRoutes.lms,
        name: 'lms',
        builder: (context, state) => const StudyMaterialsScreen(),
      ),
      GoRoute(
        path: AppRoutes.mySchedule,
        name: 'my-schedule',
        builder: (context, state) => const TimetableViewScreen(),
      ),

      // Parent Part 3 Routes
      GoRoute(
        path: AppRoutes.parentMessaging,
        name: 'parent-messaging',
        builder: (context, state) => const ParentMessagingScreen(),
      ),
      GoRoute(
        path: AppRoutes.performanceTracking,
        name: 'performance-tracking',
        builder: (context, state) => const PerformanceTrackingScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentVolunteer,
        name: 'parent-volunteer',
        builder: (context, state) => const ParentVolunteerScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentDocuments,
        name: 'parent-documents',
        builder: (context, state) => const ParentDocumentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.schoolGallery,
        name: 'school-gallery',
        builder: (context, state) => const SchoolGalleryScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentAlumni,
        name: 'parent-alumni',
        builder: (context, state) => const ParentAlumniScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentFeedback,
        name: 'parent-feedback',
        builder: (context, state) => const ParentFeedbackScreen(),
      ),

      // Common Screens
      GoRoute(
        path: AppRoutes.students,
        name: 'students',
        builder: (context, state) => const StudentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.payments,
        name: 'payments',
        builder: (context, state) => const PaymentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.books,
        name: 'books',
        builder: (context, state) => const BooksScreen(),
      ),
      GoRoute(
        path: AppRoutes.attendance,
        name: 'attendance',
        builder: (context, state) => const AttendanceScreen(),
      ),

      // Utility Routes
      GoRoute(
        path: AppRoutes.ourStory,
        name: 'our-story',
        builder: (context, state) => const OurStoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.englishTest,
        name: 'english-test',
        builder: (context, state) => const EnglishTestScreen(),
      ),
    ],
  );
});
