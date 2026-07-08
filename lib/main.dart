// ============================================================================
//  MEESHO CARE — Internal Employee Support Platform
//  Single-file Flutter prototype (Material 3, dummy data, DartPad-runnable)
// ============================================================================

import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MeeshoCareApp());

// ============================================================================
//  BRAND / THEME
// ============================================================================

class Brand {
  static const Color primary = Color(0xFF9F2089);
  static const Color primaryDark = Color(0xFF7A1568);
  static const Color primarySoft = Color(0xFFFCEEF9);
  static const Color surface = Colors.white;
  static const Color background = Color(0xFFFAF8FB);
  static const Color textDark = Color(0xFF1F1B24);
  static const Color textMuted = Color(0xFF6F667A);
  static const Color success = Color(0xFF1E9E5A);
  static const Color warning = Color(0xFFE8930C);
  static const Color info = Color(0xFF2F6FE4);

  static const double radius = 18;

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: primary.withValues(alpha: 0.07),
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
  ];
}

class MeeshoCareApp extends StatelessWidget {
  const MeeshoCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: Brand.primary,
      primary: Brand.primary,
      surface: Brand.surface,
    );

    return MaterialApp(
      title: 'Meesho Care',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: Brand.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Brand.background,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          foregroundColor: Brand.textDark,
          titleTextStyle: TextStyle(
            color: Brand.textDark,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE6DEEA)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE6DEEA)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Brand.primary, width: 1.6),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD3455B)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD3455B), width: 1.6),
          ),
          labelStyle: const TextStyle(color: Brand.textMuted),
          hintStyle: const TextStyle(color: Color(0xFFB2A8BC)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: Brand.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(54),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Brand.primary,
            minimumSize: const Size.fromHeight(54),
            side: const BorderSide(color: Brand.primary, width: 1.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Brand.textDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

/// Shared smooth page transition (fade + gentle slide up).
Route<T> smoothRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 420),
    reverseTransitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, animation, __, child) {
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

// ============================================================================
//  SHARED WIDGETS
// ============================================================================

/// Meesho logo placeholder used across the app.
class MeeshoLogo extends StatelessWidget {
  final double size;
  const MeeshoLogo({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Brand.primary, Color(0xFFC94FB0)],
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: Brand.primary.withValues(alpha: 0.30),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(Icons.favorite_rounded, color: Colors.white, size: size * 0.5),
    );
  }
}

/// A soft, rounded surface card used across the app.
class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;
  final Border? border;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.color = Colors.white,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(Brand.radius),
        border: border,
        boxShadow: Brand.softShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(Brand.radius),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case 'Resolved':
        return Brand.success;
      case 'Under Review':
        return Brand.warning;
      case 'Assigned':
        return Brand.info;
      default:
        return Brand.primary; // Submitted
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            status,
            style: TextStyle(
              color: _color,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
//  EMPLOYEE DIRECTORY  (this is your "Excel sheet", embedded as code)
// ----------------------------------------------------------------------------
//  Each row = one employee. To add your real employee list, just add entries
//  here with the same columns. Login only works for IDs present in this map,
//  and the mobile number must match the one on record.
//
//  Columns needed from your Excel:
//  Employee ID | Full Name | Mobile | Email | Department | Designation |
//  Location | Date of Joining
// ============================================================================

class Employee {
  final String id;
  final String name;
  final String mobile;
  final String email;
  final String department;
  final String designation;
  final String location;
  final String joined;

  const Employee({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.department,
    required this.designation,
    required this.location,
    required this.joined,
  });
}

const Map<String, Employee> employeeDirectory = {
  'MEE10482': Employee(
    id: 'MEE10482',
    name: 'Rahul Sharma',
    mobile: '9876543210',
    email: 'rahul.sharma@meesho.com',
    department: 'Engineering — Supply',
    designation: 'Senior Software Engineer',
    location: 'Bengaluru HQ, Karnataka',
    joined: '14 Mar 2022',
  ),
  'MEE10963': Employee(
    id: 'MEE10963',
    name: 'Priya Nair',
    mobile: '9812345678',
    email: 'priya.nair@meesho.com',
    department: 'People & Culture',
    designation: 'HR Business Partner',
    location: 'Bengaluru HQ, Karnataka',
    joined: '02 Aug 2021',
  ),
  'MEE11207': Employee(
    id: 'MEE11207',
    name: 'Arjun Verma',
    mobile: '9900112233',
    email: 'arjun.verma@meesho.com',
    department: 'Growth & Marketing',
    designation: 'Marketing Manager',
    location: 'Gurugram Office, Haryana',
    joined: '19 Jan 2023',
  ),
  'MEE11550': Employee(
    id: 'MEE11550',
    name: 'Sneha Kulkarni',
    mobile: '9765432109',
    email: 'sneha.kulkarni@meesho.com',
    department: 'Seller Operations',
    designation: 'Operations Analyst',
    location: 'Bengaluru HQ, Karnataka',
    joined: '07 Nov 2023',
  ),
};

// ============================================================================
//  CASE MODEL + APP SESSION (in-memory data store)
// ----------------------------------------------------------------------------
//  All complaints filed in this app session are stored here, per logged-in
//  user. In production this class is the single place you'd swap for a real
//  backend (Google Sheets via Apps Script, Firebase, or a REST API) — the
//  UI already reads everything through it.
// ============================================================================

class CaseItem {
  final String id;
  final String employeeId;
  final String category;
  final String date;
  final String status;
  final int timelineStep; // how far along the 5-step timeline it is
  final String? location;
  final String? description;
  final bool anonymous;
  final bool urgent;

  const CaseItem({
    required this.id,
    required this.employeeId,
    required this.category,
    required this.date,
    required this.status,
    required this.timelineStep,
    this.location,
    this.description,
    this.anonymous = false,
    this.urgent = false,
  });
}

class AppSession {
  AppSession._();

  /// The employee who logged in (null before login).
  static Employee? current;

  /// All cases filed in this run of the app (any user).
  static final ValueNotifier<List<CaseItem>> _allCases =
      ValueNotifier<List<CaseItem>>([]);

  static ValueNotifier<List<CaseItem>> get casesListenable => _allCases;

  /// Only the logged-in employee's cases.
  static List<CaseItem> get myCases => _allCases.value
      .where((c) => c.employeeId == (current?.id ?? ''))
      .toList();

  static int _seq = 123;

  static String nextComplaintId() =>
      'MC2026${(_seq++).toString().padLeft(5, '0')}';

  static void addCase(CaseItem c) {
    _allCases.value = [c, ..._allCases.value];
  }

  static void logout() {
    current = null;
  }

  static String get firstName =>
      (current?.name ?? 'there').split(' ').first;

  static String get initial =>
      (current != null && current!.name.isNotEmpty) ? current!.name[0] : 'M';
}

/// Short date like "08 Jul 2026".
String fmtDateShort(DateTime d) {
  const m = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  return '${d.day.toString().padLeft(2, '0')} ${m[d.month - 1]} ${d.year}';
}

// ============================================================================
//  SCREEN 1 — SPLASH
// ============================================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(smoothRoute(const LoginScreen()));
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: fade,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MeeshoLogo(size: 96),
                const SizedBox(height: 28),
                const Text(
                  'Meesho Care',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.6,
                    color: Brand.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Your voice matters. Speak safely.',
                  style: TextStyle(
                    fontSize: 15.5,
                    color: Brand.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 44),
                SizedBox(
                  width: 26,
                  height: 26,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.6,
                    color: Brand.primary.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
//  SCREEN 2 — LOGIN
// ============================================================================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _employeeIdCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();
  String _language = 'English';

  bool get _isHindi => _language == 'Hindi';

  @override
  void dispose() {
    _employeeIdCtrl.dispose();
    _mobileCtrl.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    final id = _employeeIdCtrl.text.trim().toUpperCase();
    final mobile = _mobileCtrl.text.trim();
    final emp = employeeDirectory[id];

    if (emp == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(_isHindi
            ? 'यह कर्मचारी आईडी हमारे रिकॉर्ड में नहीं मिली।'
            : 'Employee ID not found in our records.'),
      ));
      return;
    }
    if (emp.mobile != mobile) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(_isHindi
            ? 'मोबाइल नंबर इस आईडी के रिकॉर्ड से मेल नहीं खाता।'
            : 'Mobile number does not match this Employee ID.'),
      ));
      return;
    }

    AppSession.current = emp;
    Navigator.of(context).pushReplacement(smoothRoute(const MainShell()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: MeeshoLogo(size: 76)),
                    const SizedBox(height: 28),
                    Text(
                      _isHindi ? 'वापसी पर स्वागत है' : 'Welcome back',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: Brand.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isHindi
                          ? 'जारी रखने के लिए अपने कर्मचारी विवरण से साइन इन करें।'
                          : 'Sign in with your employee details to continue.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14.5,
                        color: Brand.textMuted,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Language toggle
                    Center(
                      child: SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: 'English',
                            label: Text('English'),
                            icon: Icon(Icons.translate_rounded, size: 17),
                          ),
                          ButtonSegment(
                            value: 'Hindi',
                            label: Text('हिन्दी'),
                            icon: Icon(Icons.language_rounded, size: 17),
                          ),
                        ],
                        selected: {_language},
                        onSelectionChanged: (s) =>
                            setState(() => _language = s.first),
                        style: SegmentedButton.styleFrom(
                          selectedBackgroundColor: Brand.primarySoft,
                          selectedForegroundColor: Brand.primary,
                          foregroundColor: Brand.textMuted,
                          side: const BorderSide(color: Color(0xFFE6DEEA)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    TextFormField(
                      controller: _employeeIdCtrl,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        labelText:
                            _isHindi ? 'कर्मचारी आईडी' : 'Employee ID',
                        hintText: 'e.g. MEE10482',
                        prefixIcon: const Icon(Icons.badge_outlined,
                            color: Brand.textMuted),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? (_isHindi
                              ? 'कृपया कर्मचारी आईडी दर्ज करें'
                              : 'Please enter your Employee ID')
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _mobileCtrl,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      decoration: InputDecoration(
                        labelText:
                            _isHindi ? 'मोबाइल नंबर' : 'Mobile Number',
                        hintText: '10-digit mobile number',
                        counterText: '',
                        prefixIcon: const Icon(Icons.phone_iphone_rounded,
                            color: Brand.textMuted),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return _isHindi
                              ? 'कृपया मोबाइल नंबर दर्ज करें'
                              : 'Please enter your mobile number';
                        }
                        if (v.trim().length != 10) {
                          return _isHindi
                              ? 'मान्य 10 अंकों का नंबर दर्ज करें'
                              : 'Enter a valid 10-digit number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 26),
                    FilledButton(
                      onPressed: _login,
                      child: Text(_isHindi ? 'लॉगिन करें' : 'Login'),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Brand.background,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFEDE5F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isHindi ? 'डेमो लॉगिन' : 'Demo logins',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: Brand.primary,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'MEE10482 · 9876543210  (Rahul)\n'
                            'MEE10963 · 9812345678  (Priya)\n'
                            'MEE11207 · 9900112233  (Arjun)',
                            style: TextStyle(
                              fontSize: 12,
                              color: Brand.textMuted,
                              height: 1.6,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _isHindi
                          ? 'सुरक्षित • गोपनीय • केवल आंतरिक उपयोग के लिए'
                          : 'Secure • Confidential • For internal use only',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Brand.textMuted.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
//  MAIN SHELL — BOTTOM NAVIGATION
// ============================================================================

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = [
    HomeDashboard(),
    MyCasesScreen(),
    WellnessScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        switchInCurve: Curves.easeOutCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.02),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: KeyedSubtree(
          key: ValueKey(_index),
          child: _pages[_index],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Brand.primary.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _index,
          backgroundColor: Colors.white,
          indicatorColor: Brand.primarySoft,
          surfaceTintColor: Colors.transparent,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded, color: Brand.primary),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.folder_outlined),
              selectedIcon: Icon(Icons.folder_rounded, color: Brand.primary),
              label: 'My Cases',
            ),
            NavigationDestination(
              icon: Icon(Icons.self_improvement_outlined),
              selectedIcon:
                  Icon(Icons.self_improvement_rounded, color: Brand.primary),
              label: 'Wellness',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded, color: Brand.primary),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
//  SCREEN 3 — HOME DASHBOARD
// ============================================================================

class _HomeAction {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget Function()? builder;

  const _HomeAction(this.title, this.subtitle, this.icon, [this.builder]);
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  static final List<_HomeAction> _actions = [
    _HomeAction('Raise a Concern', 'Report an issue safely',
        Icons.record_voice_over_rounded, () => const RaiseConcernScreen()),
    _HomeAction('My Cases', 'Track your reports', Icons.folder_shared_rounded,
        () => const MyCasesScreen(standalone: true)),
    _HomeAction('Wellness Check', 'How are you feeling?',
        Icons.self_improvement_rounded, () => const WellnessScreen(standalone: true)),
    _HomeAction('Talk to HR', 'Chat with the HR team',
        Icons.forum_rounded, () => const TalkToHRScreen()),
    _HomeAction('Suggestions', 'Share your ideas',
        Icons.lightbulb_rounded, () => const SuggestionsScreen()),
    _HomeAction('Emergency Contacts', 'Reach help quickly',
        Icons.emergency_rounded, () => const EmergencyContactsScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Brand.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi ${AppSession.firstName} 👋',
                            style: const TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                              color: Brand.textDark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'How can we support you today?',
                            style: TextStyle(
                              fontSize: 15,
                              color: Brand.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Brand.primarySoft,
                      child: Text(
                        AppSession.initial,
                        style: const TextStyle(
                          color: Brand.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 19,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Confidentiality banner
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Brand.primary, Color(0xFFB93AA0)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(Brand.radius),
                    boxShadow: [
                      BoxShadow(
                        color: Brand.primary.withValues(alpha: 0.28),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.shield_rounded, color: Colors.white, size: 30),
                      SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          'Everything you share here is confidential and handled with care.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Grid of action cards
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.98,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final a = _actions[i];
                    return SoftCard(
                      padding: const EdgeInsets.all(18),
                      onTap: () {
                        if (a.builder != null) {
                          Navigator.of(context)
                              .push(smoothRoute(a.builder!()));
                        }
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Brand.primarySoft,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child:
                                Icon(a.icon, color: Brand.primary, size: 26),
                          ),
                          const Spacer(),
                          Text(
                            a.title,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Brand.textDark,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            a.subtitle,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Brand.textMuted,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: _actions.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
//  SCREEN 4 — RAISE A CONCERN (MULTI-STEP FORM)
// ============================================================================

class ConcernData {
  String? category;
  DateTime? date;
  TimeOfDay? time;
  String location = '';
  String person = '';
  String description = '';
  bool anonymous = false;
  bool immediate = false;
  bool imageAttached = false;
  bool docAttached = false;
  bool audioAttached = false;
}

class RaiseConcernScreen extends StatefulWidget {
  const RaiseConcernScreen({super.key});

  @override
  State<RaiseConcernScreen> createState() => _RaiseConcernScreenState();
}

class _RaiseConcernScreenState extends State<RaiseConcernScreen> {
  final ConcernData _data = ConcernData();
  final _detailsFormKey = GlobalKey<FormState>();
  final _pageController = PageController();
  int _step = 0;

  static const _stepTitles = [
    'Select Category',
    'Incident Details',
    'Additional Information',
    'Review & Submit',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int step) {
    setState(() => _step = step);
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  void _next() {
    if (_step == 0 && _data.category == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category to continue')),
      );
      return;
    }
    if (_step == 1) {
      final formOk = _detailsFormKey.currentState!.validate();
      final pickersOk = _data.date != null && _data.time != null;
      if (!pickersOk) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Please select the incident date and time')),
        );
      }
      if (!formOk || !pickersOk) return;
      _detailsFormKey.currentState!.save();
    }
    if (_step < 3) _goTo(_step + 1);
  }

  void _back() {
    if (_step == 0) {
      Navigator.of(context).pop();
    } else {
      _goTo(_step - 1);
    }
  }

  void _submit() {
    final newCase = CaseItem(
      id: AppSession.nextComplaintId(),
      employeeId: AppSession.current?.id ?? 'UNKNOWN',
      category: _data.category ?? 'Other',
      date: fmtDateShort(DateTime.now()),
      status: 'Submitted',
      timelineStep: 1,
      location: _data.location,
      description: _data.description,
      anonymous: _data.anonymous,
      urgent: _data.immediate,
    );
    AppSession.addCase(newCase);
    Navigator.of(context).pushReplacement(
      smoothRoute(SuccessScreen(
        complaintId: newCase.id,
        anonymous: _data.anonymous,
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Raise a Concern'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: _back,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(4, (i) {
                      final active = i <= _step;
                      return Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeOut,
                          height: 6,
                          margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
                          decoration: BoxDecoration(
                            color: active
                                ? Brand.primary
                                : const Color(0xFFEADFEA),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Step ${_step + 1} of 4  ·  ${_stepTitles[_step]}',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Brand.primary,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _CategoryStep(
                    selected: _data.category,
                    onSelect: (c) => setState(() => _data.category = c),
                  ),
                  _DetailsStep(data: _data, formKey: _detailsFormKey),
                  _AdditionalInfoStep(
                    data: _data,
                    onChanged: () => setState(() {}),
                  ),
                  _ReviewStep(data: _data),
                ],
              ),
            ),

            // Bottom actions
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: Row(
                children: [
                  if (_step > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _back,
                        child: const Text('Back'),
                      ),
                    ),
                  if (_step > 0) const SizedBox(width: 14),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _step == 3 ? _submit : _next,
                      child: Text(_step == 3 ? 'Submit Concern' : 'Continue'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- Step 1: Category ----

class _CategoryStep extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onSelect;

  const _CategoryStep({required this.selected, required this.onSelect});

  static const _categories = <MapEntry<String, IconData>>[
    MapEntry('POSH', Icons.gavel_rounded),
    MapEntry('Misbehavior', Icons.report_rounded),
    MapEntry('Workplace Bullying', Icons.group_off_rounded),
    MapEntry('Discrimination', Icons.balance_rounded),
    MapEntry('Stress / Burnout', Icons.local_fire_department_rounded),
    MapEntry('Manager Issue', Icons.supervisor_account_rounded),
    MapEntry('Safety Concern', Icons.health_and_safety_rounded),
    MapEntry('Other', Icons.more_horiz_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      children: [
        const Text(
          'What would you like to report?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Brand.textDark,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Choose the category that best describes your concern.',
          style: TextStyle(fontSize: 13.5, color: Brand.textMuted),
        ),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.6,
          ),
          itemCount: _categories.length,
          itemBuilder: (context, i) {
            final c = _categories[i];
            final isSelected = selected == c.key;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: isSelected ? Brand.primarySoft : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color:
                      isSelected ? Brand.primary : const Color(0xFFEDE5F0),
                  width: isSelected ? 1.8 : 1,
                ),
                boxShadow: Brand.softShadow,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onSelect(c.key),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(
                              c.value,
                              size: 22,
                              color: isSelected
                                  ? Brand.primary
                                  : Brand.textMuted,
                            ),
                            const Spacer(),
                            if (isSelected)
                              const Icon(Icons.check_circle_rounded,
                                  color: Brand.primary, size: 20),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          c.key,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? Brand.primary
                                : Brand.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ---- Step 2: Incident Details ----

class _DetailsStep extends StatefulWidget {
  final ConcernData data;
  final GlobalKey<FormState> formKey;

  const _DetailsStep({required this.data, required this.formKey});

  @override
  State<_DetailsStep> createState() => _DetailsStepState();
}

class _DetailsStepState extends State<_DetailsStep> {
  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')} '
      '${const ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][d.month - 1]} '
      '${d.year}';

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.data.date ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => widget.data.date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: widget.data.time ?? TimeOfDay.now(),
    );
    if (picked != null) setState(() => widget.data.time = picked);
  }

  Widget _pickerTile({
    required IconData icon,
    required String label,
    required String? value,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE6DEEA)),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: Brand.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  value ?? label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        value != null ? FontWeight.w600 : FontWeight.w500,
                    color:
                        value != null ? Brand.textDark : Brand.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    return Form(
      key: widget.formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        children: [
          const Text(
            'Tell us what happened',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Brand.textDark,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Share as much detail as you are comfortable with.',
            style: TextStyle(fontSize: 13.5, color: Brand.textMuted),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _pickerTile(
                icon: Icons.calendar_today_rounded,
                label: 'Date',
                value: d.date != null ? _fmtDate(d.date!) : null,
                onTap: _pickDate,
              ),
              const SizedBox(width: 12),
              _pickerTile(
                icon: Icons.access_time_rounded,
                label: 'Time',
                value: d.time?.format(context),
                onTap: _pickTime,
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: d.location,
            decoration: const InputDecoration(
              labelText: 'Location',
              hintText: 'e.g. 3rd Floor, Bengaluru HQ',
              prefixIcon: Icon(Icons.place_outlined, color: Brand.textMuted),
            ),
            onChanged: (v) => d.location = v,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Please enter the location'
                : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: d.person,
            decoration: const InputDecoration(
              labelText: 'Person involved',
              hintText: 'Name or role (optional to name directly)',
              prefixIcon:
                  Icon(Icons.person_search_outlined, color: Brand.textMuted),
            ),
            onChanged: (v) => d.person = v,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Please mention the person or role involved'
                : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: d.description,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Description',
              hintText: 'Describe the incident in your own words...',
              alignLabelWithHint: true,
            ),
            onChanged: (v) => d.description = v,
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Please describe the incident';
              }
              if (v.trim().length < 20) {
                return 'Please add a little more detail (min 20 characters)';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}

// ---- Step 3: Additional Information ----

class _AdditionalInfoStep extends StatelessWidget {
  final ConcernData data;
  final VoidCallback onChanged;

  const _AdditionalInfoStep({required this.data, required this.onChanged});

  Widget _uploadButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool attached,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: attached ? Brand.primarySoft : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: attached ? Brand.primary : const Color(0xFFE6DEEA),
              width: attached ? 1.6 : 1,
            ),
            boxShadow: Brand.softShadow,
          ),
          child: Column(
            children: [
              Icon(
                attached ? Icons.check_circle_rounded : icon,
                color: attached ? Brand.primary : Brand.textMuted,
                size: 26,
              ),
              const SizedBox(height: 8),
              Text(
                attached ? 'Attached' : label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: attached ? Brand.primary : Brand.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _switchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onSwitch,
  }) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: value,
        activeColor: Brand.primary,
        onChanged: onSwitch,
        title: Row(
          children: [
            Icon(icon, size: 20, color: Brand.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Brand.textDark,
                ),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(left: 30, top: 2),
          child: Text(
            subtitle,
            style: const TextStyle(fontSize: 12.5, color: Brand.textMuted),
          ),
        ),
      ),
    );
  }

  void _dummyUpload(BuildContext context, String what, VoidCallback mark) {
    mark();
    onChanged();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$what attached (demo)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      children: [
        const Text(
          'Add supporting evidence',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Brand.textDark,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Attachments are optional but help us investigate faster.',
          style: TextStyle(fontSize: 13.5, color: Brand.textMuted),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            _uploadButton(
              context: context,
              icon: Icons.image_outlined,
              label: 'Image',
              attached: data.imageAttached,
              onTap: () => _dummyUpload(
                  context, 'Image', () => data.imageAttached = true),
            ),
            const SizedBox(width: 12),
            _uploadButton(
              context: context,
              icon: Icons.description_outlined,
              label: 'Document',
              attached: data.docAttached,
              onTap: () => _dummyUpload(
                  context, 'Document', () => data.docAttached = true),
            ),
            const SizedBox(width: 12),
            _uploadButton(
              context: context,
              icon: Icons.mic_none_rounded,
              label: 'Audio',
              attached: data.audioAttached,
              onTap: () => _dummyUpload(
                  context, 'Audio', () => data.audioAttached = true),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _switchTile(
          icon: Icons.visibility_off_rounded,
          title: 'Submit Anonymously',
          subtitle: 'Your identity will not be shared with anyone.',
          value: data.anonymous,
          onSwitch: (v) {
            data.anonymous = v;
            onChanged();
          },
        ),
        const SizedBox(height: 14),
        _switchTile(
          icon: Icons.priority_high_rounded,
          title: 'Immediate Attention Required',
          subtitle: 'Marks this concern as urgent for the response team.',
          value: data.immediate,
          onSwitch: (v) {
            data.immediate = v;
            onChanged();
          },
        ),
      ],
    );
  }
}

// ---- Step 4: Review ----

class _ReviewStep extends StatelessWidget {
  final ConcernData data;
  const _ReviewStep({required this.data});

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 118,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Brand.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Brand.textDark,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard(String title, IconData icon, List<Widget> children) {
    return SoftCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Brand.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: Brand.primary,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(height: 16, color: Color(0xFFF0E8F2)),
          ...children,
        ],
      ),
    );
  }

  String _fmtDate(DateTime? d) {
    if (d == null) return '—';
    const m = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${d.day.toString().padLeft(2, '0')} ${m[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final attachments = <String>[
      if (data.imageAttached) 'Image',
      if (data.docAttached) 'Document',
      if (data.audioAttached) 'Audio',
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      children: [
        const Text(
          'Review your concern',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Brand.textDark,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Please confirm the details below before submitting.',
          style: TextStyle(fontSize: 13.5, color: Brand.textMuted),
        ),
        const SizedBox(height: 18),
        _sectionCard('Category', Icons.category_rounded, [
          _row('Selected', data.category ?? '—'),
        ]),
        const SizedBox(height: 14),
        _sectionCard('Incident Details', Icons.event_note_rounded, [
          _row('Date', _fmtDate(data.date)),
          _row('Time', data.time?.format(context) ?? '—'),
          _row('Location', data.location.isEmpty ? '—' : data.location),
          _row('Person involved', data.person.isEmpty ? '—' : data.person),
          _row('Description',
              data.description.isEmpty ? '—' : data.description),
        ]),
        const SizedBox(height: 14),
        _sectionCard('Additional Information', Icons.tune_rounded, [
          _row('Attachments',
              attachments.isEmpty ? 'None' : attachments.join(', ')),
          _row('Anonymous', data.anonymous ? 'Yes' : 'No'),
          _row('Urgent', data.immediate ? 'Yes' : 'No'),
        ]),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Brand.primarySoft,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: const [
              Icon(Icons.lock_rounded, size: 18, color: Brand.primary),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Your report is encrypted and visible only to the assigned response team.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Brand.primaryDark,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
//  SCREEN 5 — SUCCESS
// ============================================================================

class SuccessScreen extends StatefulWidget {
  final String complaintId;
  final bool anonymous;
  const SuccessScreen({
    super.key,
    required this.complaintId,
    this.anonymous = false,
  });

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ScaleTransition(
                    scale: CurvedAnimation(
                      parent: _controller,
                      curve: Curves.elasticOut,
                    ),
                    child: Container(
                      width: 110,
                      height: 110,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Brand.success.withValues(alpha: 0.10),
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        width: 78,
                        height: 78,
                        decoration: const BoxDecoration(
                          color: Brand.success,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check_rounded,
                            color: Colors.white, size: 46),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Concern Submitted Successfully',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: Brand.textDark,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.anonymous
                        ? 'Your identity is protected. Our team will review this shortly.'
                        : 'Our team will review your concern and keep you updated.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Brand.textMuted,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SoftCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Complaint ID',
                                style: TextStyle(
                                    fontSize: 13.5, color: Brand.textMuted)),
                            Text(
                              widget.complaintId,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Brand.textDark,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 26, color: Color(0xFFF0E8F2)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text('Status',
                                style: TextStyle(
                                    fontSize: 13.5, color: Brand.textMuted)),
                            StatusBadge(status: 'Submitted'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  FilledButton(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        smoothRoute(const MainShell()),
                        (route) => false,
                      );
                    },
                    child: const Text('Back to Home'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
//  MY CASES + CASE DETAILS
// ============================================================================

class MyCasesScreen extends StatelessWidget {
  /// When opened from the Home grid it's pushed as its own route
  /// (needs a back button); inside the bottom-nav shell it doesn't.
  final bool standalone;
  const MyCasesScreen({super.key, this.standalone = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cases'),
        automaticallyImplyLeading: standalone,
      ),
      body: SafeArea(
        child: ValueListenableBuilder<List<CaseItem>>(
          valueListenable: AppSession.casesListenable,
          builder: (context, _, __) {
            final cases = AppSession.myCases;
            if (cases.isEmpty) {
              return const _EmptyCasesView();
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              itemCount: cases.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, i) {
                final c = cases[i];
            return SoftCard(
              padding: const EdgeInsets.all(18),
              onTap: () => Navigator.of(context)
                  .push(smoothRoute(CaseDetailScreen(caseItem: c))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Brand.primarySoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.description_rounded,
                            color: Brand.primary, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.id,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Brand.textDark,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              c.category,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Brand.textMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded,
                          color: Brand.textMuted),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_rounded,
                              size: 14, color: Brand.textMuted),
                          const SizedBox(width: 6),
                          Text(
                            c.date,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Brand.textMuted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      StatusBadge(status: c.status),
                    ],
                  ),
                ],
              ),
            );
              },
            );
          },
        ),
      ),
    );
  }
}

/// Shown when the logged-in employee has not filed any concern yet.
class _EmptyCasesView extends StatelessWidget {
  const _EmptyCasesView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: const BoxDecoration(
                color: Brand.primarySoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.folder_open_rounded,
                  size: 44, color: Brand.primary),
            ),
            const SizedBox(height: 22),
            const Text(
              'No cases yet',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Brand.textDark,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Concerns you raise will appear here so you\ncan track their progress.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: Brand.textMuted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size(220, 50),
              ),
              onPressed: () => Navigator.of(context)
                  .push(smoothRoute(const RaiseConcernScreen())),
              icon: const Icon(Icons.record_voice_over_rounded, size: 19),
              label: const Text('Raise a Concern'),
            ),
          ],
        ),
      ),
    );
  }
}

class CaseDetailScreen extends StatelessWidget {
  final CaseItem caseItem;
  const CaseDetailScreen({super.key, required this.caseItem});

  static const _timeline = [
    ['Submitted', 'Your concern has been received.'],
    ['Under Review', 'The case is being evaluated by the care team.'],
    ['HR Assigned', 'A dedicated HR partner has been assigned.'],
    ['Investigation', 'Facts are being gathered confidentially.'],
    ['Resolved', 'The case has been closed with an outcome.'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Case Details')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            SoftCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        caseItem.id,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Brand.textDark,
                          letterSpacing: 0.3,
                        ),
                      ),
                      StatusBadge(status: caseItem.status),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _chip(Icons.category_rounded, caseItem.category),
                      const SizedBox(width: 10),
                      _chip(Icons.calendar_today_rounded, caseItem.date),
                    ],
                  ),
                  if (caseItem.urgent || caseItem.anonymous) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        if (caseItem.urgent)
                          _chip(Icons.priority_high_rounded, 'Urgent'),
                        if (caseItem.urgent && caseItem.anonymous)
                          const SizedBox(width: 10),
                        if (caseItem.anonymous)
                          _chip(Icons.visibility_off_rounded, 'Anonymous'),
                      ],
                    ),
                  ],
                  if (caseItem.location != null &&
                      caseItem.location!.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Color(0xFFF0E8F2)),
                    const SizedBox(height: 12),
                    Text(
                      'Location: ${caseItem.location}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Brand.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  if (caseItem.description != null &&
                      caseItem.description!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      caseItem.description!,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Brand.textDark,
                        height: 1.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 12),
              child: Text(
                'Case Progress',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Brand.textDark,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            SoftCard(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
              child: Column(
                children: List.generate(_timeline.length, (i) {
                  final done = i < caseItem.timelineStep;
                  final current = i == caseItem.timelineStep - 1 &&
                      caseItem.timelineStep < _timeline.length;
                  return _TimelineTile(
                    title: _timeline[i][0],
                    subtitle: _timeline[i][1],
                    done: done,
                    isCurrent: current,
                    isLast: i == _timeline.length - 1,
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Brand.background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Brand.textMuted),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Brand.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool done;
  final bool isCurrent;
  final bool isLast;

  const _TimelineTile({
    required this.title,
    required this.subtitle,
    required this.done,
    required this.isCurrent,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final color = done ? Brand.primary : const Color(0xFFD9CEDD);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: done ? Brand.primary : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                  boxShadow: isCurrent
                      ? [
                          BoxShadow(
                            color: Brand.primary.withValues(alpha: 0.35),
                            blurRadius: 10,
                            spreadRadius: 1,
                          )
                        ]
                      : null,
                ),
                child: done
                    ? const Icon(Icons.check_rounded,
                        size: 15, color: Colors.white)
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.4,
                    margin: const EdgeInsets.symmetric(vertical: 3),
                    decoration: BoxDecoration(
                      color: done
                          ? Brand.primary.withValues(alpha: 0.5)
                          : const Color(0xFFEDE5F0),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: done ? Brand.textDark : Brand.textMuted,
                        ),
                      ),
                      if (isCurrent) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Brand.primarySoft,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Current',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: Brand.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Brand.textMuted,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
//  WELLNESS CHECK
// ============================================================================

class WellnessScreen extends StatefulWidget {
  final bool standalone;
  const WellnessScreen({super.key, this.standalone = false});

  @override
  State<WellnessScreen> createState() => _WellnessScreenState();
}

class _WellnessScreenState extends State<WellnessScreen> {
  String? _selected;

  static const _moods = <List<String>>[
    ['😄', 'Happy'],
    ['🙂', 'Fine'],
    ['😐', 'Okay'],
    ['😟', 'Stressed'],
    ['😫', 'Overwhelmed'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wellness Check'),
        automaticallyImplyLeading: widget.standalone,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            const Text(
              'How are you feeling today?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Brand.textDark,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Checking in regularly helps us support you better.',
              style: TextStyle(fontSize: 14, color: Brand.textMuted),
            ),
            const SizedBox(height: 22),
            ...List.generate(_moods.length, (i) {
              final mood = _moods[i];
              final isSelected = _selected == mood[1];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  decoration: BoxDecoration(
                    color: isSelected ? Brand.primarySoft : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? Brand.primary
                          : const Color(0xFFEDE5F0),
                      width: isSelected ? 1.8 : 1,
                    ),
                    boxShadow: Brand.softShadow,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => setState(() => _selected = mood[1]),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 15),
                        child: Row(
                          children: [
                            Text(mood[0],
                                style: const TextStyle(fontSize: 28)),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                mood[1],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? Brand.primary
                                      : Brand.textDark,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(Icons.check_circle_rounded,
                                  color: Brand.primary),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: _selected == null
                  ? const SizedBox.shrink()
                  : Container(
                      key: const ValueKey('thanks'),
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Brand.success.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: Brand.success.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.volunteer_activism_rounded,
                              color: Brand.success),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Thank you for checking in.',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Brand.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
//  TALK TO HR — CHAT
// ============================================================================

class _ChatMessage {
  final String text;
  final bool fromMe;
  final String time;
  const _ChatMessage(this.text, this.fromMe, this.time);
}

class TalkToHRScreen extends StatefulWidget {
  const TalkToHRScreen({super.key});

  @override
  State<TalkToHRScreen> createState() => _TalkToHRScreenState();
}

class _TalkToHRScreenState extends State<TalkToHRScreen> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  int _replyIndex = 0;

  late final List<_ChatMessage> _messages = [
    _ChatMessage(
        'Hi ${AppSession.firstName}! This is the Meesho Care HR desk. '
        'How can we help you today?',
        false,
        '10:02 AM'),
  ];

  static const _dummyReplies = [
    'Thanks for reaching out. Could you share a few more details?',
    'I understand. Rest assured, this conversation is completely confidential.',
    'Noted. I\'m looping in the right team member — we\'ll get back to you within 24 hours.',
    'Is there anything else you\'d like to add for now?',
  ];

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _send() {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text, true, TimeOfDay.now().format(context)));
      _inputCtrl.clear();
    });
    _scrollToBottom();

    Timer(const Duration(milliseconds: 1100), () {
      if (!mounted) return;
      setState(() {
        _messages.add(_ChatMessage(
          _dummyReplies[_replyIndex % _dummyReplies.length],
          false,
          TimeOfDay.now().format(context),
        ));
        _replyIndex++;
      });
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 19,
              backgroundColor: Brand.primarySoft,
              child: Icon(Icons.support_agent_rounded,
                  color: Brand.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('HR Support',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Brand.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'Online · replies in minutes',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Brand.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                itemCount: _messages.length,
                itemBuilder: (context, i) {
                  final m = _messages[i];
                  return Align(
                    alignment: m.fromMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.fromLTRB(15, 11, 15, 8),
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width * 0.74,
                      ),
                      decoration: BoxDecoration(
                        color: m.fromMe ? Brand.primary : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(18),
                          topRight: const Radius.circular(18),
                          bottomLeft: Radius.circular(m.fromMe ? 18 : 5),
                          bottomRight: Radius.circular(m.fromMe ? 5 : 18),
                        ),
                        boxShadow: Brand.softShadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            m.text,
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.4,
                              color: m.fromMe
                                  ? Colors.white
                                  : Brand.textDark,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            m.time,
                            style: TextStyle(
                              fontSize: 10.5,
                              color: m.fromMe
                                  ? Colors.white.withValues(alpha: 0.75)
                                  : Brand.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Brand.primary.withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        fillColor: Brand.background,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 13),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: const BorderSide(
                              color: Brand.primary, width: 1.4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Material(
                    color: Brand.primary,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: _send,
                      child: const Padding(
                        padding: EdgeInsets.all(13),
                        child: Icon(Icons.send_rounded,
                            color: Colors.white, size: 22),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
//  EMERGENCY CONTACTS
// ============================================================================

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  static const _contacts = <List<dynamic>>[
    [
      'HR Team',
      'People operations & workplace support',
      Icons.groups_rounded,
      '+91 80 4000 1234',
      'hr@meesho.com',
    ],
    [
      'POSH Committee',
      'Internal committee for POSH matters',
      Icons.gavel_rounded,
      '+91 80 4000 5678',
      'posh@meesho.com',
    ],
    [
      'Employee Assistance Program',
      'Confidential counselling, 24×7',
      Icons.psychology_rounded,
      '1800 200 3300',
      'eap@meesho.com',
    ],
    [
      'Security',
      'On-campus safety & emergencies',
      Icons.local_police_rounded,
      '+91 80 4000 9111',
      'security@meesho.com',
    ],
  ];

  void _dummyAction(BuildContext context, String action, String target) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action $target (demo)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          itemCount: _contacts.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, i) {
            final c = _contacts[i];
            return SoftCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: Brand.primarySoft,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(c[2] as IconData,
                            color: Brand.primary, size: 24),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c[0] as String,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: Brand.textDark,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              c[1] as String,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: Brand.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(46),
                          ),
                          onPressed: () => _dummyAction(
                              context, 'Calling', c[3] as String),
                          icon: const Icon(Icons.call_rounded, size: 18),
                          label: const Text('Call',
                              style: TextStyle(fontSize: 14)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(46),
                          ),
                          onPressed: () => _dummyAction(
                              context, 'Emailing', c[4] as String),
                          icon: const Icon(Icons.mail_outline_rounded,
                              size: 18),
                          label: const Text('Email',
                              style: TextStyle(fontSize: 14)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ============================================================================
//  SUGGESTIONS
// ============================================================================

class SuggestionsScreen extends StatefulWidget {
  const SuggestionsScreen({super.key});

  @override
  State<SuggestionsScreen> createState() => _SuggestionsScreenState();
}

class _SuggestionsScreenState extends State<SuggestionsScreen> {
  final _ctrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    _ctrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Thank you for your feedback!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Suggestions')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Have an idea to make Meesho better?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Brand.textDark,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Big or small, every suggestion is read by the People team.',
                  style: TextStyle(fontSize: 14, color: Brand.textMuted),
                ),
                const SizedBox(height: 22),
                TextFormField(
                  controller: _ctrl,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    hintText:
                        'Share your suggestion here...\n\ne.g. "It would be great to have quiet rooms on every floor."',
                    alignLabelWithHint: true,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please write your suggestion first'
                      : null,
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.send_rounded, size: 19),
                  label: const Text('Submit Suggestion'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
//  PROFILE
// ============================================================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget _infoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Brand.background,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 19, color: Brand.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: Brand.textMuted)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Brand.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Fallback keeps the screen safe if opened without a session.
    final emp = AppSession.current ??
        employeeDirectory.values.first;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          children: [
            SoftCard(
              padding: const EdgeInsets.all(22),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Brand.primarySoft,
                    child: Text(
                      AppSession.initial,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Brand.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          emp.name,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Brand.textDark,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          emp.designation,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Brand.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SoftCard(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  _infoTile(Icons.badge_outlined, 'Employee ID', emp.id),
                  const Divider(height: 1, color: Color(0xFFF0E8F2)),
                  _infoTile(
                      Icons.apartment_rounded, 'Department', emp.department),
                  const Divider(height: 1, color: Color(0xFFF0E8F2)),
                  _infoTile(Icons.place_outlined, 'Location', emp.location),
                  const Divider(height: 1, color: Color(0xFFF0E8F2)),
                  _infoTile(Icons.mail_outline_rounded, 'Email', emp.email),
                  const Divider(height: 1, color: Color(0xFFF0E8F2)),
                  _infoTile(Icons.phone_iphone_rounded, 'Mobile',
                      '+91 ${emp.mobile}'),
                  const Divider(height: 1, color: Color(0xFFF0E8F2)),
                  _infoTile(Icons.event_rounded, 'Joined', emp.joined),
                ],
              ),
            ),
            const SizedBox(height: 22),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFD3455B),
                side: const BorderSide(color: Color(0xFFD3455B), width: 1.4),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: const Text('Log out?',
                        style: TextStyle(fontWeight: FontWeight.w800)),
                    content: const Text(
                        'You will need to sign in again to use Meesho Care.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(100, 44),
                        ),
                        onPressed: () {
                          AppSession.logout();
                          Navigator.of(ctx).pop();
                          Navigator.of(context).pushAndRemoveUntil(
                            smoothRoute(const LoginScreen()),
                            (route) => false,
                          );
                        },
                        child: const Text('Log out'),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.logout_rounded, size: 19),
              label: const Text('Logout'),
            ),
            const SizedBox(height: 14),
            const Center(
              child: Text(
                'Meesho Care v1.0.0 · Internal use only',
                style: TextStyle(fontSize: 12, color: Brand.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
