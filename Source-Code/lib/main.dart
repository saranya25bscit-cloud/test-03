import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/stories_screen.dart';
import 'screens/topics_screen.dart';
import 'services/audio_service.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  await storage.load();
  runApp(ListenlyApp(storage: storage));
}

class ListenlyApp extends StatefulWidget {
  final StorageService storage;
  const ListenlyApp({super.key, required this.storage});

  @override
  State<ListenlyApp> createState() => _ListenlyAppState();
}

class _ListenlyAppState extends State<ListenlyApp> {
  final AudioService _audio = AudioService();

  @override
  void dispose() {
    _audio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.storage,
      builder: (context, _) {
        final isDark = widget.storage.progress.darkMode;
        return MaterialApp(
          title: 'Listenly',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          home: MainShell(storage: widget.storage, audio: _audio),
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  final StorageService storage;
  final AudioService audio;

  const MainShell({
    super.key,
    required this.storage,
    required this.audio,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 0;

  static const _titles = [
    'Listenly',
    'Topics',
    'Stories',
    'Smart Quiz',
    'Progress',
  ];

  void _setTab(int index) {
    if (_tabIndex == index) return;
    widget.audio.stop();
    setState(() => _tabIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.storage.progress.darkMode;
    final screens = [
      HomeScreen(
        storage: widget.storage,
        audio: widget.audio,
        onJumpToTab: _setTab,
      ),
      TopicsScreen(storage: widget.storage, audio: widget.audio),
      StoriesScreen(storage: widget.storage, audio: widget.audio),
      QuizScreen(storage: widget.storage, audio: widget.audio),
      ProgressScreen(storage: widget.storage),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_tabIndex],
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: widget.storage.toggleDarkMode,
          ),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: _setTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum),
            label: 'Topics',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Stories',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}
