import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const SmartQuizApp());

class SmartQuizApp extends StatelessWidget {
  const SmartQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Quiz',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5146E5)),
        scaffoldBackgroundColor: const Color(0xFFF5F6FC),
        fontFamily: 'Roboto',
      ),
      home: const QuizHomePage(),
    );
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;

  const QuizQuestion(this.question, this.options, this.answer, this.explanation);
}

const questions = <QuizQuestion>[
  QuizQuestion('Flutter is primarily used to build which type of applications?', ['Only Android apps', 'Cross-platform user interfaces', 'Only websites', 'Database servers'], 1, 'Flutter builds cross-platform user interfaces from a single codebase.'),
  QuizQuestion('Which programming language is used by Flutter?', ['Kotlin', 'Swift', 'Dart', 'JavaScript'], 2, 'Flutter applications are written in Dart.'),
  QuizQuestion('What is the entry point of a typical Dart application?', ['startApp()', 'main()', 'run()', 'init()'], 1, 'Dart starts execution from the main() function.'),
  QuizQuestion('Which function commonly launches a Flutter widget tree?', ['runApp()', 'startWidget()', 'buildApp()', 'launch()'], 0, 'runApp() attaches the supplied widget to the screen.'),
  QuizQuestion('What is the root widget in many Flutter apps?', ['Text', 'Scaffold', 'MaterialApp', 'Container'], 2, 'MaterialApp configures a Material Design application.'),
  QuizQuestion('Which widget provides a basic Material page structure?', ['Scaffold', 'Padding', 'Row', 'Icon'], 0, 'Scaffold provides areas such as app bar, body and floating action button.'),
  QuizQuestion('Which widget arranges children vertically?', ['Row', 'Column', 'Stack', 'Wrap'], 1, 'Column lays out its children vertically.'),
  QuizQuestion('Which widget arranges children horizontally?', ['Column', 'ListView', 'Row', 'Center'], 2, 'Row lays out its children horizontally.'),
  QuizQuestion('Which widget displays a single line or paragraph of text?', ['Text', 'Image', 'IconButton', 'AppBar'], 0, 'Text displays a string with optional styling.'),
  QuizQuestion('Which widget makes its child fill available space in a Row or Column?', ['Center', 'Expanded', 'SizedBox', 'Divider'], 1, 'Expanded takes the available flexible space in a Flex layout.'),
  QuizQuestion('What does setState() do in a StatefulWidget?', ['Deletes the widget', 'Requests a rebuild after state changes', 'Starts the app', 'Saves to a database'], 1, 'setState notifies Flutter that the state changed and the UI should rebuild.'),
  QuizQuestion('Which widget is appropriate when the UI does not manage mutable local state?', ['StatefulWidget', 'InheritedWidget', 'StatelessWidget', 'Form'], 2, 'StatelessWidget describes UI that depends only on its inputs.'),
  QuizQuestion('Which method creates the widget UI?', ['dispose()', 'build()', 'deactivate()', 'initState()'], 1, 'The build() method describes the widget subtree.'),
  QuizQuestion('Which lifecycle method is called once when State is inserted?', ['initState()', 'build()', 'setState()', 'didUpdateWidget()'], 0, 'initState() is called once when the State object is created and inserted.'),
  QuizQuestion('Which lifecycle method is used to release resources?', ['initState()', 'build()', 'dispose()', 'create()'], 2, 'dispose() is where controllers, listeners and other resources are released.'),
  QuizQuestion('What is hot reload mainly used for?', ['Reinstalling Android', 'Applying code changes while preserving much of app state', 'Clearing all app data', 'Publishing to Play Store'], 1, 'Hot reload updates code in the running app without a full restart in many cases.'),
  QuizQuestion('Which file declares Flutter package dependencies?', ['analysis_options.yaml', 'pubspec.yaml', 'README.md', 'gradle.properties'], 1, 'pubspec.yaml declares packages, assets, fonts and project metadata.'),
  QuizQuestion('Which command fetches packages declared in pubspec.yaml?', ['flutter clean', 'flutter pub get', 'flutter doctor -v', 'dart format'], 1, 'flutter pub get resolves and downloads the project dependencies.'),
  QuizQuestion('Which widget is commonly used for a scrollable list of many items?', ['ListView', 'Row', 'Card', 'AspectRatio'], 0, 'ListView provides a scrollable list and can build items lazily.'),
  QuizQuestion('Which widget stacks children on top of one another?', ['Column', 'Stack', 'Table', 'Wrap'], 1, 'Stack positions children relative to the same rectangular area.'),
  QuizQuestion('Which widget adds empty space with a fixed size?', ['SizedBox', 'Scaffold', 'MaterialApp', 'Navigator'], 0, 'SizedBox can impose a fixed width, height or both.'),
  QuizQuestion('Which widget is commonly used to show a tappable Material button?', ['ElevatedButton', 'Text', 'SafeArea', 'Spacer'], 0, 'ElevatedButton is a Material button with elevation.'),
  QuizQuestion('What is the purpose of Navigator in Flutter?', ['Manage routes and screen navigation', 'Style text', 'Store images', 'Compile Dart'], 0, 'Navigator manages a stack of routes.'),
  QuizQuestion('Which method pushes a new route onto the Navigator stack?', ['Navigator.pop()', 'Navigator.push()', 'setState()', 'Theme.of()'], 1, 'Navigator.push() adds a route to the navigation stack.'),
  QuizQuestion('Which method returns to the previous route?', ['Navigator.pop()', 'Navigator.push()', 'runApp()', 'dispose()'], 0, 'Navigator.pop() removes the current route.'),
  QuizQuestion('Which widget provides tabs in a Material app?', ['TabBar', 'ListTile', 'DrawerHeader', 'SnackBar'], 0, 'TabBar displays a row of tabs, typically paired with TabBarView.'),
  QuizQuestion('Which widget is used to collect and validate form fields?', ['Form', 'Stack', 'Icon', 'Divider'], 0, 'Form groups fields and supports validation through a FormState key.'),
  QuizQuestion('Which controller is commonly used to read text from a TextField?', ['ScrollController', 'TextEditingController', 'AnimationController', 'PageController'], 1, 'TextEditingController exposes and manages the text field value.'),
  QuizQuestion('What does a validator in TextFormField usually return when input is valid?', ['An error string', 'null', 'false', 'A Widget'], 1, 'A null return indicates that the field has no validation error.'),
  QuizQuestion('Which keyword marks a Dart variable whose value cannot be reassigned?', ['var', 'dynamic', 'final', 'late'], 2, 'final variables can be assigned once.'),
  QuizQuestion('Which Dart collection stores unique values?', ['List', 'Set', 'Map', 'Queue'], 1, 'A Set stores unique elements.'),
  QuizQuestion('Which Dart collection stores key-value pairs?', ['List', 'Set', 'Map', 'String'], 2, 'A Map associates keys with values.'),
  QuizQuestion('What does async indicate in Dart?', ['The function is asynchronous', 'The function is private', 'The function is constant', 'The function is a constructor'], 0, 'async functions can use await and return a Future.'),
  QuizQuestion('What does await do inside an async function?', ['Waits for a Future result', 'Stops the operating system', 'Creates a new widget', 'Deletes a Future'], 0, 'await suspends the async function until the Future completes.'),
  QuizQuestion('Which type represents a value that may become available later?', ['Widget', 'Future', 'BuildContext', 'State'], 1, 'Future represents a result that will be available asynchronously.'),
  QuizQuestion('Which widget is designed to build UI from a Future?', ['FutureBuilder', 'BuilderOnly', 'StreamList', 'AsyncColumn'], 0, 'FutureBuilder rebuilds based on the state of a Future.'),
  QuizQuestion('Which widget listens to a stream of asynchronous events?', ['FutureBuilder', 'StreamBuilder', 'Form', 'Container'], 1, 'StreamBuilder builds UI from the latest event emitted by a Stream.'),
  QuizQuestion('What is JSON commonly used for in app development?', ['Data interchange', 'Drawing icons', 'Managing screen pixels', 'Compiling code'], 0, 'JSON is a common text format for exchanging structured data.'),
  QuizQuestion('Which Flutter package is commonly used to make HTTP requests?', ['http', 'path_provider', 'cupertino_icons', 'collection'], 0, 'The http package provides APIs for HTTP requests.'),
  QuizQuestion('What does CRUD stand for?', ['Create, Read, Update, Delete', 'Copy, Run, Undo, Debug', 'Create, Render, Upload, Download', 'Compile, Read, Use, Deploy'], 0, 'CRUD describes the four basic data operations.'),
  QuizQuestion('Which database is available through the sqflite Flutter plugin?', ['SQLite', 'MongoDB', 'Redis', 'Neo4j'], 0, 'sqflite provides access to SQLite databases on supported platforms.'),
  QuizQuestion('What is the purpose of a primary key in a database table?', ['Uniquely identify a row', 'Style a row', 'Encrypt the app', 'Sort images'], 0, 'A primary key uniquely identifies each record in a table.'),
  QuizQuestion('Which tool is used to inspect Flutter project issues and environment?', ['flutter doctor', 'flutter publish', 'dart delete', 'flutter screen'], 0, 'flutter doctor reports the status of Flutter and its toolchain dependencies.'),
  QuizQuestion('What is the purpose of pubspec assets declaration?', ['Bundle assets such as images', 'Create database tables', 'Set Android permissions only', 'Define routes'], 0, 'Assets declared in pubspec.yaml can be bundled with the application.'),
  QuizQuestion('Which widget helps keep content away from system intrusions such as notches?', ['SafeArea', 'Stack', 'Opacity', 'Wrap'], 0, 'SafeArea adds padding to avoid operating-system intrusions.'),
  QuizQuestion('What does MediaQuery commonly provide?', ['Screen and accessibility information', 'Database records', 'HTTP responses', 'Dart compiler logs'], 0, 'MediaQuery exposes information such as screen size and text scaling.'),
  QuizQuestion('What is a Key used for in Flutter widgets?', ['Help Flutter identify widgets across rebuilds', 'Encrypt source code', 'Connect to Wi-Fi', 'Create an APK signature'], 0, 'Keys help Flutter match widgets and preserve the correct element state.'),
  QuizQuestion('Which command creates a new Flutter project?', ['flutter create', 'flutter build new', 'dart install app', 'flutter init apk'], 0, 'flutter create generates a new Flutter project scaffold.'),
  QuizQuestion('Which build output is commonly used to distribute an Android app to a device?', ['APK', 'PSD', 'DOCX', 'CSV'], 0, 'An APK is an Android application package that can be installed on Android devices.'),
  QuizQuestion('What is required before publishing an Android app to Google Play?', ['A properly signed release build', 'Only a debug build', 'A Dart file renamed to APK', 'A screenshot only'], 0, 'A release app bundle or APK must be correctly signed for distribution.'),
];

enum EndReason { manual, timeout, cheating, connectionLost }

class QuizHomePage extends StatefulWidget {
  const QuizHomePage({super.key});
  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> with WidgetsBindingObserver {
  static const int durationSeconds = 60 * 60;
  final Map<int, int> answers = {};
  final Set<int> skipped = {};
  int current = 0;
  int remaining = durationSeconds;
  Timer? timer;
  Timer? lifecycleCheckTimer;
  StreamSubscription<List<ConnectivityResult>>? networkSub;
  bool started = false;
  bool submitted = false;
  bool online = false;
  bool handlingEnd = false;
  EndReason? endReason;
  String? resultMessage;
  bool loadingStudent = true;
  String? studentName;
  String? studentRoll;
  bool finalResultSaved = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadStudent();
    _checkNetwork();
    networkSub = Connectivity().onConnectivityChanged.listen((results) {
      final connected = results.any((r) => r != ConnectivityResult.none);
      if (mounted) setState(() => online = connected);
      if (started && !submitted && !connected) {
        _endQuiz(EndReason.connectionLost);
      }
    });
  }

  Future<void> _loadStudent() async {
    final prefs = await SharedPreferences.getInstance();
    final savedRoll = prefs.getString('active_student_roll');
    if (savedRoll != null) {
      final savedName = prefs.getString('student_${savedRoll}_name') ?? '';
      final isSubmitted = prefs.getBool('student_${savedRoll}_submitted') ?? false;
      if (mounted) {
        setState(() {
          studentRoll = savedRoll;
          studentName = savedName;
          finalResultSaved = isSubmitted;
          if (isSubmitted) {
            submitted = true;
            started = false;
            endReason = EndReason.values.firstWhere(
              (e) => e.name == (prefs.getString('student_${savedRoll}_reason') ?? 'manual'),
              orElse: () => EndReason.manual,
            );
            final rawAnswers = prefs.getString('student_${savedRoll}_answers');
            if (rawAnswers != null) {
              final decoded = jsonDecode(rawAnswers) as Map<String, dynamic>;
              answers
                ..clear()
                ..addAll(decoded.map((k, v) => MapEntry(int.parse(k), v as int)));
            }
            final rawSkipped = prefs.getStringList('student_${savedRoll}_skipped') ?? [];
            skipped
              ..clear()
              ..addAll(rawSkipped.map(int.parse));
          }
          loadingStudent = false;
        });
      }
    } else if (mounted) {
      setState(() => loadingStudent = false);
    }
  }

  Future<void> _enrollStudent(String name, String roll) async {
    final cleanName = name.trim();
    final cleanRoll = roll.trim().toUpperCase();
    if (cleanName.isEmpty || cleanRoll.isEmpty) {
      _showMessage('Please enter your name and roll number.');
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final rolls = prefs.getStringList('enrolled_student_rolls') ?? [];
    final alreadyEnrolled = rolls.contains(cleanRoll);

    if (!alreadyEnrolled && rolls.length >= 50) {
      _showMessage('Enrollment is full. Only 50 students can enroll.');
      return;
    }

    if (alreadyEnrolled) {
      final savedName = prefs.getString('student_${cleanRoll}_name') ?? '';
      if (savedName.toLowerCase() != cleanName.toLowerCase()) {
        _showMessage('This roll number is already enrolled with a different name.');
        return;
      }
    } else {
      rolls.add(cleanRoll);
      await prefs.setStringList('enrolled_student_rolls', rolls);
      await prefs.setString('student_${cleanRoll}_name', cleanName);
    }

    await prefs.setString('active_student_roll', cleanRoll);
    if (!mounted) return;

    final isSubmitted = prefs.getBool('student_${cleanRoll}_submitted') ?? false;
    setState(() {
      studentName = prefs.getString('student_${cleanRoll}_name') ?? cleanName;
      studentRoll = cleanRoll;
      finalResultSaved = isSubmitted;
      loadingStudent = false;
      if (isSubmitted) {
        submitted = true;
        started = false;
        endReason = EndReason.values.firstWhere(
          (e) => e.name == (prefs.getString('student_${cleanRoll}_reason') ?? 'manual'),
          orElse: () => EndReason.manual,
        );
        final rawAnswers = prefs.getString('student_${cleanRoll}_answers');
        if (rawAnswers != null) {
          final decoded = jsonDecode(rawAnswers) as Map<String, dynamic>;
          answers
            ..clear()
            ..addAll(decoded.map((k, v) => MapEntry(int.parse(k), v as int)));
        }
        skipped
          ..clear()
          ..addAll((prefs.getStringList('student_${cleanRoll}_skipped') ?? []).map(int.parse));
      }
    });
  }

  Future<void> _switchStudent() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('active_student_roll');
    if (!mounted) return;
    setState(() {
      studentName = null;
      studentRoll = null;
      finalResultSaved = false;
      submitted = false;
      started = false;
      endReason = null;
      answers.clear();
      skipped.clear();
      current = 0;
      remaining = durationSeconds;
    });
  }

  Future<void> _saveFinalStudentResult(EndReason reason) async {
    final roll = studentRoll;
    if (roll == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('student_${roll}_submitted', true);
    await prefs.setString('student_${roll}_reason', reason.name);
    await prefs.setString('student_${roll}_answers', jsonEncode(
      answers.map((key, value) => MapEntry(key.toString(), value)),
    ));
    await prefs.setStringList(
      'student_${roll}_skipped',
      skipped.map((value) => value.toString()).toList(),
    );
    await prefs.setInt('student_${roll}_score', _score);
    await prefs.setBool('student_${roll}_retake_allowed', false);
    if (mounted) setState(() => finalResultSaved = true);
  }

  Future<void> _checkNetwork() async {
    final results = await Connectivity().checkConnectivity();
    if (!mounted) return;
    setState(() => online = results.any((r) => r != ConnectivityResult.none));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!started || submitted) return;

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      // Android may pause the app briefly while the user turns Wi-Fi/mobile
      // data off. Check connectivity before classifying the event as cheating.
      lifecycleCheckTimer?.cancel();
      lifecycleCheckTimer = Timer(const Duration(milliseconds: 1200), () async {
        if (!mounted || submitted || !started) return;

        final results = await Connectivity().checkConnectivity();
        final connected = results.any((r) => r != ConnectivityResult.none);

        if (mounted) setState(() => online = connected);

        if (!connected) {
          await _endQuiz(EndReason.connectionLost);
        } else {
          await _endQuiz(EndReason.cheating);
        }
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    timer?.cancel();
    lifecycleCheckTimer?.cancel();
    networkSub?.cancel();
    super.dispose();
  }

  void _startQuiz() async {
    if (finalResultSaved) {
      _showMessage('Your result has already been submitted. Retake is not allowed.');
      return;
    }
    await _checkNetwork();
    if (!online) {
      _showMessage('An internet connection is required to start the quiz.');
      return;
    }
    setState(() {
      started = true;
      submitted = false;
      answers.clear();
      skipped.clear();
      current = 0;
      remaining = durationSeconds;
      endReason = null;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || submitted) return;
      if (remaining <= 1) {
        _endQuiz(EndReason.timeout);
      } else {
        setState(() => remaining--);
      }
    });
  }

  Future<void> _saveAttempt(EndReason reason) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_attempt_reason', reason.name);
    await prefs.setInt('last_attempt_score', _score);
    await prefs.setInt('last_attempt_answered', answers.length);
    await prefs.setInt('last_attempt_skipped', skipped.length);
    await prefs.setBool('last_attempt_retake_allowed', reason != EndReason.cheating);
  }

  int get _score {
    var score = 0;
    answers.forEach((index, answer) {
      if (questions[index].answer == answer) score++;
    });
    return score;
  }

  int get _wrong => answers.length - _score;

  Future<void> _endQuiz(EndReason reason) async {
    if (submitted || handlingEnd || !started) return;
    handlingEnd = true;
    timer?.cancel();
    lifecycleCheckTimer?.cancel();
    setState(() {
      submitted = true;
      endReason = reason;
      started = false;
    });
    await _saveAttempt(reason);
    await _saveFinalStudentResult(reason);
    if (!mounted) return;
    handlingEnd = false;
    if (reason == EndReason.connectionLost) {
      _showMessage('Internet connection lost. Your saved answers have been graded. You may retake the quiz.');
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  String get _timeText {
    final h = (remaining ~/ 3600).toString().padLeft(2, '0');
    final m = ((remaining % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (remaining % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  void _choose(int option) {
    if (submitted) return;
    setState(() {
      answers[current] = option;
      skipped.remove(current);
    });
  }

  void _skip() {
    if (submitted) return;
    setState(() {
      answers.remove(current);
      skipped.add(current);
      if (current < questions.length - 1) current++;
    });
  }

  void _next() {
    if (current < questions.length - 1) setState(() => current++);
  }

  void _previous() {
    if (current > 0) setState(() => current--);
  }

  Future<void> _manualSubmit() async {
    if (answers.length + skipped.length < questions.length) {
      final remainingCount = questions.length - answers.length - skipped.length;
      final confirm = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Submit quiz?'),
          content: Text('$remainingCount question(s) are still unanswered. Do you want to submit anyway?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Continue quiz')),
            FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Submit')),
          ],
        ),
      );
      if (confirm != true) return;
    }
    await _endQuiz(EndReason.manual);
  }

  String _reasonLabel(EndReason? reason) {
    switch (reason) {
      case EndReason.manual: return 'Submitted by student';
      case EndReason.timeout: return 'Time expired — auto submitted';
      case EndReason.cheating: return 'Quiz submitted due to app exit / navigation';
      case EndReason.connectionLost:
        return 'Connection interrupted — your saved answers were graded and this result is final.';
      default: return 'Quiz completed';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loadingStudent) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (studentRoll == null) return _loginPage();
    if (submitted) return _resultPage();
    if (!started) return _welcomePage();
    return _quizPage();
  }

  Widget _loginPage() {
    final nameController = TextEditingController();
    final rollController = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 135,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5146E5), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: const Icon(Icons.school_rounded, size: 68, color: Colors.white),
                ),
                const SizedBox(height: 26),
                const Text(
                  'STUDENT ENROLLMENT',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter your details to access the Flutter quiz.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: 'Student name',
                    prefixIcon: const Icon(Icons.person_outline),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: rollController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    labelText: 'Roll number',
                    prefixIcon: const Icon(Icons.badge_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAE8FF),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF5146E5)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Only 50 students can enroll. Each roll number can submit the quiz once.',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => _enrollStudent(nameController.text, rollController.text),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('CONTINUE', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _welcomePage() {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF5146E5), Color(0xFF8B5CF6)]),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Icon(Icons.quiz_rounded, size: 76, color: Colors.white),
                ),
                const SizedBox(height: 28),
                const Text('SMART QUIZ', textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                const SizedBox(height: 8),
                Text('Flutter & App Development', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
                const SizedBox(height: 18),
                Text(
                  'Welcome, ${studentName ?? 'Student'}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Roll No: ${studentRoll ?? ''}',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
                const SizedBox(height: 18),
                _infoTile(Icons.help_outline, '50 MCQs', 'Attempt or skip each question'),
                _infoTile(Icons.timer_outlined, '60 minutes', 'Timer starts only after pressing Start'),
                _infoTile(Icons.wifi, 'Internet required', 'Connection is checked before starting'),
                _infoTile(Icons.assessment_outlined, 'Detailed result', 'Marks, correct, wrong, skipped and answer review'),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      Icon(online ? Icons.wifi : Icons.wifi_off, color: online ? Colors.green : Colors.red),
                      const SizedBox(width: 10),
                      Expanded(child: Text(online ? 'Internet connection detected' : 'No internet connection', style: const TextStyle(fontWeight: FontWeight.w600))),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: _switchStudent,
                  icon: const Icon(Icons.switch_account),
                  label: const Text('Switch student'),
                ),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: _startQuiz,
                  style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 17), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text('START QUIZ', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: const Color(0xFFEAE8FF), child: Icon(icon, color: const Color(0xFF5146E5))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          ])),
        ],
      ),
    );
  }

  Widget _quizPage() {
    final q = questions[current];
    final completed = answers.length + skipped.length;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _endQuiz(EndReason.cheating);
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Smart Quiz', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(color: remaining < 300 ? Colors.red.shade50 : const Color(0xFFEAE8FF), borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                Icon(Icons.timer, size: 17, color: remaining < 300 ? Colors.red : const Color(0xFF5146E5)),
                const SizedBox(width: 5),
                Text(_timeText, style: TextStyle(fontWeight: FontWeight.bold, color: remaining < 300 ? Colors.red : const Color(0xFF5146E5))),
              ]),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Question ${current + 1} of ${questions.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('$completed/${questions.length} completed', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                  ]),
                  const SizedBox(height: 8),
                  ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: (current + 1) / questions.length, minHeight: 7)),
                ]),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('FLUTTER & APP DEVELOPMENT', style: TextStyle(fontSize: 11, letterSpacing: 1.2, color: const Color(0xFF5146E5), fontWeight: FontWeight.w800)),
                    const SizedBox(height: 12),
                    Text(q.question, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, height: 1.35)),
                    const SizedBox(height: 22),
                    ...List.generate(q.options.length, (i) {
                      final selected = answers[current] == i;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 11),
                        child: InkWell(
                          onTap: () => _choose(i),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: selected ? const Color(0xFFEAE8FF) : Colors.white,
                              border: Border.all(color: selected ? const Color(0xFF5146E5) : const Color(0xFFE5E7EB), width: selected ? 1.8 : 1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(children: [
                              CircleAvatar(radius: 14, backgroundColor: selected ? const Color(0xFF5146E5) : const Color(0xFFF0F1F5), child: Text(String.fromCharCode(65 + i), style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: selected ? Colors.white : Colors.black87))),
                              const SizedBox(width: 12),
                              Expanded(child: Text(q.options[i], style: const TextStyle(fontWeight: FontWeight.w500))),
                              if (selected) const Icon(Icons.check_circle, color: Color(0xFF5146E5)),
                            ]),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Row(children: [
                      OutlinedButton.icon(onPressed: skipped.contains(current) || answers.containsKey(current) ? () => setState(() { skipped.remove(current); answers.remove(current); }) : null, icon: const Icon(Icons.refresh), label: const Text('Clear')),
                      const Spacer(),
                      TextButton.icon(onPressed: _skip, icon: const Icon(Icons.skip_next), label: const Text('Skip')),
                    ]),
                  ]),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Color(0x11000000), blurRadius: 12, offset: Offset(0, -3))]),
                child: Row(children: [
                  OutlinedButton(onPressed: current > 0 ? _previous : null, child: const Text('Previous')),
                  const Spacer(),
                  OutlinedButton(onPressed: current < questions.length - 1 ? _next : null, child: const Text('Next')),
                  const SizedBox(width: 8),
                  FilledButton(onPressed: _manualSubmit, child: const Text('Submit')),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultPage() {
    final reason = endReason;
    final percentage = (_score / questions.length * 100).round();
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result'), automaticallyImplyLeading: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF5146E5), Color(0xFF8B5CF6)]), borderRadius: BorderRadius.circular(22)),
              child: Column(children: [
                const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 48),
                const SizedBox(height: 8),
                const Text('Your Result', style: TextStyle(color: Colors.white70, fontSize: 15)),
                Text('${studentName ?? 'Student'} • ${studentRoll ?? ''}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                Text('$_score / ${questions.length}', style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w900)),
                Text('$percentage% score', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ]),
            ),
            const SizedBox(height: 16),
            Row(children: [
              _statCard('Correct', '$_score', Colors.green),
              const SizedBox(width: 8),
              _statCard('Wrong', '$_wrong', Colors.red),
              const SizedBox(width: 8),
              _statCard('Skipped', '${questions.length - answers.length}', Colors.orange),
            ]),
            const SizedBox(height: 16),
            Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Text(_reasonLabel(reason), style: const TextStyle(fontWeight: FontWeight.w600))),
            const SizedBox(height: 20),
            const Text('Answer Review', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...List.generate(questions.length, (i) {
              final q = questions[i];
              final chosen = answers[i];
              final isCorrect = chosen != null && chosen == q.answer;
              final isSkipped = chosen == null;
              if (isCorrect) {
                return _reviewTile(i, q, chosen, true, false);
              }
              return _reviewTile(i, q, chosen, false, isSkipped);
            }),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _switchStudent,
              icon: const Icon(Icons.switch_account),
              label: const Text('Back to student login'),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEAE8FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Your result has been submitted and locked. A second attempt or result change is not allowed.',
                style: TextStyle(color: Color(0xFF5146E5), fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, Color color) {
    return Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Column(children: [
      Text(value, style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: color)),
      Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade700)),
    ])));
  }

  Widget _reviewTile(int index, QuizQuestion q, int? chosen, bool correct, bool isSkipped) {
    final color = isSkipped ? Colors.orange : correct ? Colors.green : Colors.red;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withValues(alpha: .25))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Q${index + 1}. ${q.question}', style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(isSkipped ? 'Your answer: Skipped' : 'Your answer: ${q.options[chosen!]}', style: TextStyle(color: color, fontSize: 13)),
        if (!correct) Text('Correct answer: ${q.options[q.answer]}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600, fontSize: 13)),
        if (!correct) Padding(padding: const EdgeInsets.only(top: 6), child: Text(q.explanation, style: TextStyle(color: Colors.grey.shade700, fontSize: 12))),
      ]),
    );
  }
}
