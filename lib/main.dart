import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'dart:ui' as ui;

// --- THEME SERVICE ---
class ThemeService with ChangeNotifier {
  bool _isDarkMode = true;

  bool get isDarkMode => _isDarkMode;

  ThemeService() {
    _loadThemeMode();
  }

  void _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? true;
    notifyListeners();
  }

  void toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = !_isDarkMode;
    prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }
}

// --- LANGUAGE SERVICE ---
class LanguageService with ChangeNotifier {
  Locale _locale = const Locale('en');
  final Map<String, Map<String, String>> _localizedStrings = {
    'en': {
      'appName': 'Professional To-Do App',
      'developedBy': 'Developed by Akash Singh',
      'addTask': 'Add New Task',
      'editTask': 'Edit Task',
      'taskTitle': 'Task Title',
      'description': 'Description',
      'category': 'Category',
      'priority': 'Priority',
      'dueDate': 'Due Date',
      'notSet': 'Not set',
      'subtasks': 'Subtasks 📝',
      'attachments': 'Attachments 📎',
      'addImage': 'Add Image',
      'changeImage': 'Change Image',
      'saveChanges': 'Save Changes',
      'createTask': 'Create Task',
      'searchTasks': '🔍 Search tasks...',
      'all': 'All',
      'today': 'Today',
      'upcoming': 'Upcoming',
      'overdue': 'Overdue',
      'completed': 'Completed',
      'tasks': 'Tasks',
      'sortBy': 'Sort by',
      'filterBy': 'Filter by',
      'sortByDueDate': '📅 Sort by Due Date',
      'sortByPriority': '⭐ Sort by Priority',
      'noTasksFound': 'No tasks found. 😔',
      'deleteTask': '🗑️ Delete Task?',
      'deleteConfirm': 'Are you sure you want to delete "%s"?',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'home': 'Home',
      'calendar': 'Calendar',
      'stats': 'Stats',
      'settings': 'Settings',
      'generalSettings': 'General Settings ⚙️',
      'themeMode': 'Theme Mode',
      'language': 'Language',
      'taskDefaults': 'Task Defaults ✨',
      'defaultTaskPriority': 'Default Task Priority',
      'defaultTaskCategory': 'Default Task Category',
      'recurringTaskDefaults': 'Recurring task defaults',
      'layoutSorting': 'Layout & Sorting 🎨',
      'taskListLayout': 'Task List Layout',
      'defaultSorting': 'Default Sorting',
      'dataManagement': 'Data Management 💾',
      'accountSync': 'Account & Sync',
      'backupRestore': 'Backup & Restore',
      'clearAllData': 'Clear All Data',
      'clearDataWarning': 'Are you sure you want to clear all tasks? This action cannot be undone.',
      'appInfo': 'App Info ℹ️',
      'version': 'Version',
      'feedbackSupport': 'Feedback & Support',
      'imagePickingNotSupported': 'Image picking is not supported on web. 🚫',
      'selectLanguage': 'Select Language',
      'listView': 'List View',
      'gridView': 'Grid View',
      'taskAnalytics': 'Task Analytics 📈',
      'dailyProductivity': 'Daily Productivity 🚀',
      'taskBreakdown': 'Task Breakdown 📊',
      'completedCount': 'Completed',
      'pendingCount': 'Pending',
      'high': 'High',
      'medium': 'Medium',
      'low': 'Low',
      'addSubtask': 'Add Subtask',
      'subtaskTitle': 'Subtask %s',
    },
    'hi': {
      'appName': 'पेशेवर टू-डू ऐप',
      'developedBy': 'आकाश सिंह द्वारा विकसित',
      'addTask': 'नया कार्य जोड़ें',
      'editTask': 'कार्य संपादित करें',
      'taskTitle': 'कार्य शीर्षक',
      'description': 'विवरण',
      'category': 'श्रेणी',
      'priority': 'प्राथमिकता',
      'dueDate': 'नियत तारीख',
      'notSet': 'सेट नहीं',
      'subtasks': 'उपकार्य 📝',
      'attachments': 'संलग्नक 📎',
      'addImage': 'छवि जोड़ें',
      'changeImage': 'छवि बदलें',
      'saveChanges': 'परिवर्तन सहेजें',
      'createTask': 'कार्य बनाएं',
      'searchTasks': '🔍 कार्य खोजें...',
      'all': 'सभी',
      'today': 'आज',
      'upcoming': 'आगामी',
      'overdue': 'देर से',
      'completed': 'पूरा हुआ',
      'tasks': 'कार्य',
      'sortBy': 'इसके अनुसार क्रमबद्ध करें',
      'filterBy': 'इसके अनुसार फ़िल्टर करें',
      'sortByDueDate': '📅 नियत तारीख के अनुसार क्रमबद्ध करें',
      'sortByPriority': '⭐ प्राथमिकता के अनुसार क्रमबद्ध करें',
      'noTasksFound': 'कोई कार्य नहीं मिला। 😔',
      'deleteTask': '🗑️ कार्य हटाएं?',
      'deleteConfirm': '"%s" को हटाना सुनिश्चित करें?',
      'cancel': 'रद्द करें',
      'delete': 'हटाएं',
      'home': 'होम',
      'calendar': 'कैलेंडर',
      'stats': 'सांख्यिकी',
      'settings': 'सेटिंग्स',
      'generalSettings': 'सामान्य सेटिंग्स ⚙️',
      'themeMode': 'थीम मोड',
      'language': 'भाषा',
      'taskDefaults': 'कार्य डिफ़ॉल्ट ✨',
      'defaultTaskPriority': 'डिफ़ॉल्ट कार्य प्राथमिकता',
      'defaultTaskCategory': 'डिफ़ॉल्ट कार्य श्रेणी',
      'recurringTaskDefaults': 'आवर्ती कार्य डिफ़ॉल्ट',
      'layoutSorting': 'लेआउट और सॉर्टिंग 🎨',
      'taskListLayout': 'कार्य सूची लेआउट',
      'defaultSorting': 'डिफ़ॉल्ट सॉर्टिंग',
      'dataManagement': 'डेटा प्रबंधन 💾',
      'accountSync': 'खाता और सिंक',
      'backupRestore': 'बैकअप और पुनर्स्थापना',
      'clearAllData': 'सभी डेटा साफ़ करें',
      'clearDataWarning': 'क्या आप सभी कार्य हटाना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।',
      'appInfo': 'ऐप जानकारी ℹ️',
      'version': 'संस्करण',
      'feedbackSupport': 'फीडबैक और समर्थन',
      'imagePickingNotSupported': 'वेब पर छवि चुनना समर्थित नहीं है। 🚫',
      'selectLanguage': 'भाषा चुनें',
      'listView': 'सूची दृश्य',
      'gridView': 'ग्रिड दृश्य',
      'taskAnalytics': 'कार्य विश्लेषण 📈',
      'dailyProductivity': 'दैनिक उत्पादकता 🚀',
      'taskBreakdown': 'कार्य का विश्लेषण 📊',
      'completedCount': 'पूरा हुआ',
      'pendingCount': 'लंबित',
      'high': 'उच्च',
      'medium': 'मध्यम',
      'low': 'निम्न',
      'addSubtask': 'उपकार्य जोड़ें',
      'subtaskTitle': 'उपकार्य %s',
    }
  };

  String translate(String key, {List<String>? args}) {
    String? localizedString = _localizedStrings[_locale.languageCode]?[key];
    if (localizedString == null) return key;
    if (args != null) {
      for (int i = 0; i < args.length; i++) {
        localizedString = localizedString!.replaceAll('%s', args[i]);
      }
    }
    return localizedString!;
  }

  Locale get locale => _locale;

  LanguageService() {
    _loadLocale();
  }

  void _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final String? langCode = prefs.getString('languageCode');
    if (langCode != null) {
      _locale = Locale(langCode);
    }
    notifyListeners();
  }

  void setLocale(Locale newLocale) async {
    final prefs = await SharedPreferences.getInstance();
    if (_locale != newLocale) {
      _locale = newLocale;
      prefs.setString('languageCode', newLocale.languageCode);
      notifyListeners();
    }
  }
}

// --- MODELS ---
class Subtask {
  String title;
  bool isDone;

  Subtask({required this.title, this.isDone = false});

  Map<String, dynamic> toJson() => {
    'title': title,
    'isDone': isDone,
  };

  factory Subtask.fromJson(Map<String, dynamic> json) => Subtask(
    title: json['title'],
    isDone: json['isDone'],
  );
}

class Task {
  String id;
  String title;
  String description;
  String category;
  DateTime? dueDate;
  String priority;
  bool isDone;
  bool isPinned;
  List<Subtask> subtasks;
  String? imagePath;
  DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.category = 'Personal 🏡',
    this.dueDate,
    this.priority = 'Low ⬇️',
    this.isDone = false,
    this.isPinned = false,
    List<Subtask>? subtasks,
    this.imagePath,
    required this.createdAt,
  }) : subtasks = subtasks ?? [];

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'category': category,
    'dueDate': dueDate?.toIso8601String(),
    'priority': priority,
    'isDone': isDone,
    'isPinned': isPinned,
    'subtasks': subtasks.map((s) => s.toJson()).toList(),
    'imagePath': imagePath,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    description: json['description'] ?? '',
    category: json['category'] ?? 'Personal 🏡',
    dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
    priority: json['priority'] ?? 'Low ⬇️',
    isDone: json['isDone'] ?? false,
    isPinned: json['isPinned'] ?? false,
    subtasks: (json['subtasks'] as List?)?.map((s) => Subtask.fromJson(s)).toList() ?? [],
    imagePath: json['imagePath'],
    createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
  );
}

// --- MAIN APP WIDGET ---
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeService()),
        ChangeNotifierProvider(create: (context) => LanguageService()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeService, LanguageService>(
      builder: (context, themeService, languageService, child) {
        return MaterialApp(
          title: languageService.translate('appName'),
          locale: languageService.locale,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', 'US'),
            Locale('hi', 'IN'),
          ],
          theme: themeService.isDarkMode
              ? ThemeData.dark().copyWith(
            primaryColor: const Color(0xFF6A1B9A),
            scaffoldBackgroundColor: const Color(0xFF121212),
            cardColor: const Color(0xFF1E1E1E),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1E1E1E),
              elevation: 0,
              titleTextStyle: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Colors.white),
              bodyMedium: TextStyle(color: Colors.white70),
              titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              titleMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            floatingActionButtonTheme: const FloatingActionButtonThemeData(
              backgroundColor: Color(0xFF6A1B9A),
              foregroundColor: Colors.white,
            ),
          )
              : ThemeData.light().copyWith(
            primaryColor: const Color(0xFF00796B),
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
            cardColor: const Color(0xFFFFFFFF),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFFFFFFF),
              elevation: 1,
              iconTheme: IconThemeData(color: Colors.black87),
              titleTextStyle: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Colors.black87),
              bodyMedium: TextStyle(color: Colors.black54),
              titleLarge: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
              titleMedium: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
            ),
            floatingActionButtonTheme: const FloatingActionButtonThemeData(
              backgroundColor: Color(0xFF00796B),
              foregroundColor: Colors.white,
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // We get a new context from the MaterialApp, so it's safe to use
    final languageService = Provider.of<LanguageService>(context);

    Future.delayed(const Duration(seconds: 2), () {
      if (context.mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => TodoAppHome(themeService: Provider.of<ThemeService>(context, listen: false)),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
      }
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 80, color: Theme.of(context).primaryColor),
            const SizedBox(height: 20),
            Text(
              languageService.translate('appName'),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 10),
            Text(
              languageService.translate('developedBy'),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}

class TodoAppHome extends StatefulWidget {
  final ThemeService themeService;

  const TodoAppHome({super.key, required this.themeService});

  @override
  State<TodoAppHome> createState() => _TodoAppHomeState();
}

class _TodoAppHomeState extends State<TodoAppHome> {
  List<Task> _tasks = [];
  int _selectedIndex = 0;
  String _searchQuery = '';
  String _sortBy = 'Due Date';
  String _filterCategory = 'All';
  String _currentView = 'All';
  String _listLayout = 'List View';
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = ['All', 'Work 💼', 'Personal 🏡', 'Shopping 🛒', 'Study 📚', 'Health ❤️'];
  final List<String> _priorities = ['Low ⬇️', 'Medium ➡️', 'High ⬆️'];
  final List<String> _sortingOptions = ['Due Date', 'Priority'];
  String _defaultPriority = 'Low ⬇️';
  String _defaultCategory = 'Personal 🏡';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    try {
      await _loadTasks();
      await _loadSettings();
    } catch (e) {
      print('Error loading data: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High ⬆️':
        return Colors.red[400]!;
      case 'Medium ➡️':
        return Colors.amber[600]!;
      case 'Low ⬇️':
        return Colors.green[400]!;
      default:
        return Colors.grey;
    }
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final tasksJson = prefs.getString('tasks');
      if (tasksJson != null && tasksJson.isNotEmpty) {
        final List<dynamic> taskList = jsonDecode(tasksJson);
        if (taskList is List) {
          if (mounted) {
            setState(() {
              _tasks = taskList.map((e) => Task.fromJson(e)).toList();
            });
          }
        } else {
          await prefs.remove('tasks');
          if (mounted) {
            setState(() {
              _tasks = [];
            });
          }
        }
      }
    } catch (e) {
      await prefs.remove('tasks');
      if (mounted) {
        setState(() {
          _tasks = [];
        });
      }
    }
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _defaultPriority = prefs.getString('defaultPriority') ?? 'Low ⬇️';
        _defaultCategory = prefs.getString('defaultCategory') ?? 'Personal 🏡';
        _sortBy = prefs.getString('sortBy') ?? 'Due Date';
        _listLayout = prefs.getString('listLayout') ?? 'List View';

        if (!_sortingOptions.contains(_sortBy)) {
          _sortBy = 'Due Date';
          prefs.setString('sortBy', _sortBy);
        }
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = jsonEncode(_tasks.map((e) => e.toJson()).toList());
    prefs.setString('tasks', tasksJson);
  }

  Future<void> _saveSettings(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, value);
    _loadSettings();
  }

  List<Task> get _filteredAndSortedTasks {
    List<Task> filteredTasks = _tasks.where((task) {
      final isToday = task.dueDate != null &&
          task.dueDate!.year == DateTime.now().year &&
          task.dueDate!.month == DateTime.now().month &&
          task.dueDate!.day == DateTime.now().day;
      final isOverdue = task.dueDate != null && task.dueDate!.isBefore(DateTime.now().toLocal()) && !task.isDone;
      final isUpcoming = task.dueDate != null && task.dueDate!.isAfter(DateTime.now().toLocal()) && !isToday && !isOverdue;
      final isPending = !task.isDone;
      final isCompleted = task.isDone;

      if (_currentView == 'Today' && !isToday) return false;
      if (_currentView == 'Pending' && !isPending) return false;
      if (_currentView == 'Overdue' && !isOverdue) return false;
      if (_currentView == 'Upcoming' && !isUpcoming) return false;
      if (_currentView == 'Completed' && !isCompleted) return false;

      final matchesSearch = _searchQuery.isEmpty || task.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _filterCategory == 'All' || task.category == _filterCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    filteredTasks.sort((a, b) {
      if (a.isPinned != b.isPinned) {
        return a.isPinned ? -1 : 1;
      }
      switch (_sortBy) {
        case 'Priority':
          final priorityOrder = {'High ⬆️': 3, 'Medium ➡️': 2, 'Low ⬇️': 1};
          return priorityOrder[b.priority]! - priorityOrder[a.priority]!;
        case 'Due Date':
          if (a.dueDate == null && b.dueDate == null) return 0;
          if (a.dueDate == null) return 1;
          if (b.dueDate == null) return -1;
          return a.dueDate!.compareTo(b.dueDate!);
        default:
          return 0;
      }
    });

    return filteredTasks;
  }

  void _showTaskPage({Task? task}) async {
    final result = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => AddEditTaskPage(
          task: task,
          defaultCategory: _defaultCategory,
          defaultPriority: _defaultPriority,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );

    if (result != null) {
      setState(() {
        if (task != null) {
          final index = _tasks.indexWhere((t) => t.id == result.id);
          if (index != -1) {
            _tasks[index] = result;
          }
        } else {
          _tasks.add(result);
        }
      });
      _saveTasks();
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    setState(() {
      _tasks = [];
      _defaultCategory = 'Personal 🏡';
      _defaultPriority = 'Low ⬇️';
    });
    _saveTasks();
  }

  void _confirmDelete(Task task) {
    final languageService = Provider.of<LanguageService>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(languageService.translate('deleteTask')),
        content: Text(languageService.translate('deleteConfirm', args: [task.title])),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(languageService.translate('cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _tasks.removeWhere((t) => t.id == task.id);
              });
              _saveTasks();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(languageService.translate('delete')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);
    final List<Widget> widgetOptions = [
      _buildTodoListScreen(languageService),
      CalendarScreen(tasks: _tasks, showTaskPage: _showTaskPage),
      StatsScreen(tasks: _tasks),
      SettingsScreen(
        toggleTheme: widget.themeService.toggleTheme,
        isDarkMode: widget.themeService.isDarkMode,
        defaultCategory: _defaultCategory,
        defaultPriority: _defaultPriority,
        onSaveSettings: _saveSettings,
        onClearData: _clearAllData,
        sortBy: _sortBy,
        onSortByChanged: (newSortBy) {
          setState(() {
            _sortBy = newSortBy;
            _saveSettings('sortBy', newSortBy);
          });
        },
        listLayout: _listLayout,
        onListLayoutChanged: (newLayout) {
          setState(() {
            _listLayout = newLayout;
            _saveSettings('listLayout', newLayout);
          });
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(languageService.translate('appName')),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              // TODO: Implement user profile functionality
            },
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : widgetOptions.elementAt(_selectedIndex),
      ),
      floatingActionButton: _selectedIndex == 0 && !_isLoading
          ? FloatingActionButton(
        onPressed: () => _showTaskPage(),
        tooltip: languageService.translate('addTask'),
        child: const Icon(Icons.add),
      )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).cardColor,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: const Icon(Icons.home_outlined), label: languageService.translate('home')),
          BottomNavigationBarItem(icon: const Icon(Icons.calendar_today_outlined), label: languageService.translate('calendar')),
          BottomNavigationBarItem(icon: const Icon(Icons.bar_chart_outlined), label: languageService.translate('stats')),
          BottomNavigationBarItem(icon: const Icon(Icons.settings_outlined), label: languageService.translate('settings')),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Theme.of(context).textTheme.bodyMedium?.color,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildTodoListScreen(LanguageService languageService) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: languageService.translate('searchTasks'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip(languageService.translate('all'), '✨'),
                    _buildFilterChip(languageService.translate('today'), '🗓️'),
                    _buildFilterChip(languageService.translate('upcoming'), '⏰'),
                    _buildFilterChip(languageService.translate('overdue'), '⚠️'),
                    _buildFilterChip(languageService.translate('completed'), '✅'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(languageService.translate('tasks'), style: Theme.of(context).textTheme.titleLarge),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.sort),
                    onSelected: (String result) {
                      setState(() {
                        _sortBy = result;
                      });
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(value: 'Due Date', child: Text(languageService.translate('sortByDueDate'))),
                      PopupMenuItem<String>(value: 'Priority', child: Text(languageService.translate('sortByPriority'))),
                    ],
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.filter_list),
                    onSelected: (String result) {
                      setState(() {
                        _filterCategory = result;
                      });
                    },
                    itemBuilder: (BuildContext context) => _categories.map((String category) {
                      return PopupMenuItem<String>(
                        value: category,
                        child: Text(languageService.translate('filterBy') + ' ' + category),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _filteredAndSortedTasks.isEmpty
              ? Center(child: Text(languageService.translate('noTasksFound'), style: Theme.of(context).textTheme.bodyMedium))
              : _buildTaskList(_listLayout),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, String emoji) {
    bool isSelected = _currentView == label;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: ChoiceChip(
        label: Text('$emoji $label'),
        selected: isSelected,
        selectedColor: Theme.of(context).primaryColor,
        backgroundColor: Theme.of(context).cardColor,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
        ),
        onSelected: (selected) {
          if (selected) {
            setState(() {
              _currentView = label;
            });
          }
        },
      ),
    );
  }

  Widget _buildTaskList(String layout) {
    if (layout == 'Grid View') {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: _filteredAndSortedTasks.length,
        itemBuilder: (context, index) {
          final task = _filteredAndSortedTasks[index];
          return _TaskGridCard(
            task: task,
            onToggleDone: (value) {
              setState(() {
                task.isDone = value;
              });
              _saveTasks();
            },
            onEdit: () => _showTaskPage(task: task),
            onPin: () {
              setState(() {
                task.isPinned = !task.isPinned;
              });
              _saveTasks();
            },
            onDelete: () => _confirmDelete(task),
            getPriorityColor: _getPriorityColor,
          );
        },
      );
    } else {
      return ReorderableListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filteredAndSortedTasks.length,
        onReorder: (int oldIndex, int newIndex) {
          setState(() {
            if (newIndex > oldIndex) {
              newIndex -= 1;
            }
            final Task taskToMove = _filteredAndSortedTasks.removeAt(oldIndex);
            _filteredAndSortedTasks.insert(newIndex, taskToMove);

            final int originalOldIndex = _tasks.indexWhere((task) => task.id == taskToMove.id);
            _tasks.removeAt(originalOldIndex);
            final int originalNewIndex = _tasks.length > newIndex ? _tasks.indexWhere((task) => task.id == _filteredAndSortedTasks[newIndex].id) : _tasks.length;
            _tasks.insert(originalNewIndex, taskToMove);
          });
          _saveTasks();
        },
        itemBuilder: (context, index) {
          final task = _filteredAndSortedTasks[index];
          return _TaskCard(
            key: ValueKey(task.id),
            task: task,
            onToggleDone: (bool value) {
              setState(() {
                task.isDone = value;
              });
              _saveTasks();
            },
            onEdit: () => _showTaskPage(task: task),
            onPin: () {
              setState(() {
                task.isPinned = !task.isPinned;
              });
              _saveTasks();
            },
            onDelete: () => _confirmDelete(task),
            getPriorityColor: _getPriorityColor,
          );
        },
      );
    }
  }
}

class _TaskGridCard extends StatelessWidget {
  final Task task;
  final ValueChanged<bool> onToggleDone;
  final VoidCallback onEdit;
  final VoidCallback onPin;
  final VoidCallback onDelete;
  final Color Function(String) getPriorityColor;

  const _TaskGridCard({
    required this.task,
    required this.onToggleDone,
    required this.onEdit,
    required this.onPin,
    required this.onDelete,
    required this.getPriorityColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: task.isPinned ? BorderSide(color: Theme.of(context).primaryColor, width: 2) : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      decoration: task.isDone ? TextDecoration.lineThrough : null,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: Icon(task.isPinned ? Icons.push_pin : Icons.push_pin_outlined, color: task.isPinned ? Theme.of(context).primaryColor : null),
                  onPressed: onPin,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                Chip(
                  label: Text(task.priority),
                  backgroundColor: getPriorityColor(task.priority),
                  labelStyle: const TextStyle(fontSize: 12, color: Colors.white),
                  padding: const EdgeInsets.all(4),
                ),
                Chip(
                  label: Text(task.category),
                  backgroundColor: Theme.of(context).cardColor,
                  labelStyle: Theme.of(context).textTheme.bodyMedium,
                  padding: const EdgeInsets.all(4),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  task.dueDate != null ? DateFormat('MMM dd').format(task.dueDate!) : '',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                IconButton(icon: const Icon(Icons.edit_outlined, size: 20), onPressed: onEdit),
                IconButton(icon: const Icon(Icons.delete_outlined, size: 20, color: Colors.red), onPressed: onDelete),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final Task task;
  final ValueChanged<bool> onToggleDone;
  final VoidCallback onEdit;
  final VoidCallback onPin;
  final VoidCallback onDelete;
  final Color Function(String) getPriorityColor;

  const _TaskCard({
    required Key key,
    required this.task,
    required this.onToggleDone,
    required this.onEdit,
    required this.onPin,
    required this.onDelete,
    required this.getPriorityColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final subtaskDoneCount = task.subtasks.where((s) => s.isDone).length;
    final totalSubtasks = task.subtasks.length;
    final languageService = Provider.of<LanguageService>(context);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: task.isPinned ? BorderSide(color: Theme.of(context).primaryColor, width: 2) : BorderSide.none,
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Checkbox(
          value: task.isDone,
          onChanged: (value) => onToggleDone(value!),
          activeColor: getPriorityColor(task.priority),
        ),
        title: Text(
          task.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (task.dueDate != null)
              Text(
                  '🗓️ ${languageService.translate('dueDate')}: ${DateFormat('MMM dd, yyyy').format(task.dueDate!)}',
                  style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                Chip(
                  label: Text(task.priority),
                  backgroundColor: getPriorityColor(task.priority),
                  labelStyle: const TextStyle(fontSize: 12, color: Colors.white),
                  padding: const EdgeInsets.all(4),
                ),
                Chip(
                  label: Text(task.category),
                  backgroundColor: Theme.of(context).cardColor,
                  labelStyle: Theme.of(context).textTheme.bodyMedium,
                  padding: const EdgeInsets.all(4),
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(task.isPinned ? Icons.push_pin : Icons.push_pin_outlined, color: task.isPinned ? Theme.of(context).primaryColor : null),
          onPressed: onPin,
        ),
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (task.description.isNotEmpty)
                  Text(task.description, style: Theme.of(context).textTheme.bodyMedium),
                if (task.imagePath != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(task.imagePath!),
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                if (totalSubtasks > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                    child: Text('${languageService.translate('subtasks')}: $subtaskDoneCount/$totalSubtasks done',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ),
                ...task.subtasks.map((subtask) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children: [
                      Icon(subtask.isDone ? Icons.check_box : Icons.check_box_outline_blank,
                        color: subtask.isDone ? getPriorityColor(task.priority) : Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          subtask.title,
                          style: TextStyle(
                            decoration: subtask.isDone ? TextDecoration.lineThrough : null,
                            color: subtask.isDone
                                ? Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.5)
                                : Theme.of(context).textTheme.bodyMedium?.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                )).toList(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(icon: const Icon(Icons.edit_outlined), onPressed: onEdit),
                    IconButton(icon: const Icon(Icons.delete_outlined, color: Colors.red), onPressed: onDelete),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CalendarScreen extends StatefulWidget {
  final List<Task> tasks;
  final Function({Task? task}) showTaskPage;

  const CalendarScreen({super.key, required this.tasks, required this.showTaskPage});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  List<Task> _getTasksForDay(DateTime day) {
    return widget.tasks.where((task) =>
    task.dueDate != null &&
        task.dueDate!.year == day.year &&
        task.dueDate!.month == day.month &&
        task.dueDate!.day == day.day
    ).toList();
  }

  bool _hasTask(DateTime day) {
    return _getTasksForDay(day).isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  setState(() {
                    _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1);
                  });
                },
              ),
              Text(
                DateFormat('MMMM yyyy', languageService.locale.languageCode).format(_focusedDay),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  setState(() {
                    _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1);
                  });
                },
              ),
            ],
          ),
        ),
        _buildCalendarGrid(),
        if (_selectedDay != null)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: _getTasksForDay(_selectedDay!).map((task) => Card(
                child: ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.category),
                  trailing: Text(task.priority),
                  onTap: () => widget.showTaskPage(task: task),
                ),
              )).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildCalendarGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
      ),
      itemCount: 42,
      itemBuilder: (context, index) {
        final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
        final firstDayOfWeek = firstDayOfMonth.weekday;
        final dayIndex = index - firstDayOfWeek + 1;
        if (dayIndex <= 0 || dayIndex > DateTime(_focusedDay.year, _focusedDay.month + 1, 0).day) {
          return const SizedBox.shrink();
        }

        final day = DateTime(_focusedDay.year, _focusedDay.month, dayIndex);
        final isToday = day.year == DateTime.now().year && day.month == DateTime.now().month && day.day == DateTime.now().day;
        final isSelected = _selectedDay != null && day.year == _selectedDay!.year && day.month == _selectedDay!.month && day.day == _selectedDay!.day;
        final hasTask = _hasTask(day);

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedDay = day;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isSelected ? Theme.of(context).primaryColor : null,
              borderRadius: BorderRadius.circular(8),
              border: isToday ? Border.all(color: Theme.of(context).primaryColor, width: 2) : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  dayIndex.toString(),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
                    fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (hasTask)
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class StatsScreen extends StatelessWidget {
  final List<Task> tasks;

  const StatsScreen({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);
    final completedTasks = tasks.where((task) => task.isDone).length;
    final pendingTasks = tasks.length - completedTasks;
    final totalTasks = tasks.length;
    final categories = tasks.map((e) => e.category).toSet().toList();
    final Map<String, int> categoryCounts = {};
    for (var cat in categories) {
      categoryCounts[cat] = tasks.where((t) => t.category == cat).length;
    }

    final Map<String, int> dailyCompletedTasks = {};
    for (int i = 0; i < 7; i++) {
      final date = DateTime.now().subtract(Duration(days: i));
      final formattedDate = DateFormat('E').format(date);
      dailyCompletedTasks[formattedDate] = tasks.where((t) => t.isDone && t.createdAt.day == date.day && t.createdAt.month == date.month && t.createdAt.year == date.year).length;
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(languageService.translate('taskAnalytics'), style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 32),
            Center(
              child: SizedBox(
                width: 200,
                height: 200,
                child: CustomPaint(
                  painter: PieChartPainter(
                    completed: completedTasks,
                    pending: pendingTasks,
                    total: totalTasks,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem(context, languageService.translate('completedCount'), Colors.green),
                const SizedBox(width: 16),
                _buildLegendItem(context, languageService.translate('pendingCount'), Colors.orange),
              ],
            ),
            const SizedBox(height: 32),
            Text(languageService.translate('dailyProductivity'), style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: CustomPaint(
                painter: BarChartPainter(dailyCompletedTasks),
              ),
            ),
            const SizedBox(height: 32),
            Text(languageService.translate('taskBreakdown'), style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ...categoryCounts.entries.map((entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('• ${entry.key}', style: Theme.of(context).textTheme.bodyMedium),
                  Text('${entry.value}', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, String text, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          color: color,
        ),
        const SizedBox(width: 8),
        Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class PieChartPainter extends CustomPainter {
  final int completed;
  final int pending;
  final int total;
  PieChartPainter({required this.completed, required this.pending, required this.total});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2);
    final completedPaint = Paint()..color = Colors.green;
    final pendingPaint = Paint()..color = Colors.orange;
    final completedSweepAngle = (total > 0) ? (completed / total) * 2 * pi : 0.0;
    final pendingSweepAngle = (total > 0) ? (pending / total) * 2 * pi : 0.0;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      completedSweepAngle,
      true,
      completedPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2 + completedSweepAngle,
      pendingSweepAngle,
      true,
      pendingPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class BarChartPainter extends CustomPainter {
  final Map<String, int> data;
  BarChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) {
      return;
    }
    final maxCount = data.values.isNotEmpty ? data.values.reduce(max) : 0;
    final barWidth = size.width / (data.length * 2);
    final barSpacing = size.width / (data.length * 4);
    final paint = Paint()..color = Colors.blueGrey;

    double x = barSpacing;
    data.forEach((day, count) {
      final barHeight = (count / (maxCount == 0 ? 1 : maxCount)) * size.height;
      final rect = Rect.fromLTWH(x, size.height - barHeight, barWidth, barHeight);
      canvas.drawRect(rect, paint);
      final textPainter = TextPainter(
        text: TextSpan(
          text: day,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
        textDirection: ui.TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x + (barWidth - textPainter.width) / 2, size.height - barHeight - 20));
      x += barWidth + barSpacing;
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class SettingsScreen extends StatefulWidget {
  final VoidCallback? toggleTheme;
  final bool? isDarkMode;
  final String defaultPriority;
  final String defaultCategory;
  final Function(String key, String value) onSaveSettings;
  final VoidCallback onClearData;
  final String sortBy;
  final Function(String) onSortByChanged;
  final String listLayout;
  final Function(String) onListLayoutChanged;

  const SettingsScreen({
    super.key,
    this.toggleTheme,
    this.isDarkMode,
    required this.defaultPriority,
    required this.defaultCategory,
    required this.onSaveSettings,
    required this.onClearData,
    required this.sortBy,
    required this.onSortByChanged,
    required this.listLayout,
    required this.onListLayoutChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late String _currentDefaultPriority;
  late String _currentDefaultCategory;
  final List<String> _priorities = ['Low ⬇️', 'Medium ➡️', 'High ⬆️'];
  final List<String> _categories = ['Work 💼', 'Personal 🏡', 'Shopping 🛒', 'Study 📚', 'Health ❤️'];
  final List<String> _sortingOptions = ['Due Date', 'Priority'];
  final List<String> _layoutOptions = ['List View', 'Grid View'];

  @override
  void initState() {
    super.initState();
    _currentDefaultPriority = widget.defaultPriority;
    _currentDefaultCategory = widget.defaultCategory;
  }

  void _showClearDataConfirmation() {
    final languageService = Provider.of<LanguageService>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('⚠️ ' + languageService.translate('clearAllData')),
        content: Text(languageService.translate('clearDataWarning')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(languageService.translate('cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              widget.onClearData();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(languageService.translate('clearAllData')),
          ),
        ],
      ),
    );
  }

  void _showLanguageSelection() {
    final languageService = Provider.of<LanguageService>(context, listen: false);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(languageService.translate('selectLanguage'), style: Theme.of(context).textTheme.titleLarge),
            ),
            ListTile(
              title: const Text('English'),
              trailing: languageService.locale.languageCode == 'en' ? const Icon(Icons.check) : null,
              onTap: () {
                languageService.setLocale(const Locale('en', 'US'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('हिंदी'),
              trailing: languageService.locale.languageCode == 'hi' ? const Icon(Icons.check) : null,
              onTap: () {
                languageService.setLocale(const Locale('hi', 'IN'));
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSettingsSectionHeader(context, languageService.translate('generalSettings')),
        _buildSettingsTile(
          context,
          languageService.translate('themeMode'),
          Icons.brightness_6_outlined,
          trailing: Switch(
            value: widget.isDarkMode ?? true,
            onChanged: (value) => widget.toggleTheme?.call(),
          ),
        ),
        _buildSettingsTile(
          context,
          languageService.translate('language'),
          Icons.language,
          onTap: _showLanguageSelection,
        ),
        _buildSettingsSectionHeader(context, languageService.translate('taskDefaults')),
        _buildSettingsDropdownTile(
          context,
          languageService.translate('defaultTaskPriority'),
          _priorities,
          _currentDefaultPriority,
              (String? newValue) {
            if (newValue != null) {
              setState(() {
                _currentDefaultPriority = newValue;
              });
              widget.onSaveSettings('defaultPriority', newValue);
            }
          },
        ),
        _buildSettingsDropdownTile(
          context,
          languageService.translate('defaultTaskCategory'),
          _categories,
          _currentDefaultCategory,
              (String? newValue) {
            if (newValue != null) {
              setState(() {
                _currentDefaultCategory = newValue;
              });
              widget.onSaveSettings('defaultCategory', newValue);
            }
          },
        ),
        _buildSettingsTile(
          context,
          languageService.translate('recurringTaskDefaults'),
          Icons.event_repeat,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${languageService.translate('recurringTaskDefaults')} not implemented.')),
            );
          },
        ),
        _buildSettingsSectionHeader(context, languageService.translate('layoutSorting')),
        _buildSettingsDropdownTile(
          context,
          languageService.translate('taskListLayout'),
          _layoutOptions,
          widget.listLayout,
              (String? newValue) {
            if (newValue != null) {
              widget.onListLayoutChanged(newValue);
            }
          },
        ),
        _buildSettingsDropdownTile(
          context,
          languageService.translate('defaultSorting'),
          _sortingOptions,
          widget.sortBy,
              (String? newValue) {
            if (newValue != null) {
              widget.onSortByChanged(newValue);
            }
          },
        ),
        _buildSettingsSectionHeader(context, languageService.translate('dataManagement')),
        _buildSettingsTile(
          context,
          languageService.translate('accountSync'),
          Icons.cloud_sync_outlined,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${languageService.translate('accountSync')} not implemented.')),
            );
          },
        ),
        _buildSettingsTile(
          context,
          languageService.translate('backupRestore'),
          Icons.cloud_upload_outlined,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${languageService.translate('backupRestore')} not implemented.')),
            );
          },
        ),
        _buildSettingsTile(
          context,
          languageService.translate('clearAllData'),
          Icons.delete_forever_outlined,
          textColor: Colors.red,
          iconColor: Colors.red,
          onTap: _showClearDataConfirmation,
        ),
        _buildSettingsSectionHeader(context, languageService.translate('appInfo')),
        _buildSettingsTile(
          context,
          languageService.translate('version'),
          Icons.info_outline,
          trailing: Text('1.0.0', style: Theme.of(context).textTheme.bodyMedium),
        ),
        _buildSettingsTile(
          context,
          languageService.translate('feedbackSupport'),
          Icons.support_agent_outlined,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FeedbackFormPage()),
            );
          },
        ),
        const SizedBox(height: 50),
        Center(child: Text(languageService.translate('developedBy'), style: Theme.of(context).textTheme.bodySmall)),
      ],
    );
  }

  Widget _buildSettingsSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }

  Widget _buildSettingsTile(
      BuildContext context,
      String title,
      IconData icon, {
        Widget? trailing,
        VoidCallback? onTap,
        Color? textColor,
        Color? iconColor,
      }) {
    return Column(
      children: [
        ListTile(
          title: Text(title, style: TextStyle(color: textColor)),
          leading: Icon(icon, color: iconColor ?? Theme.of(context).primaryColor),
          trailing: trailing ?? const Icon(Icons.chevron_right),
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 0),
        ),
        const Divider(),
      ],
    );
  }

  Widget _buildSettingsDropdownTile(
      BuildContext context,
      String title,
      List<String> options,
      String selectedValue,
      ValueChanged<String?> onChanged,
      ) {
    return Column(
      children: [
        ListTile(
          title: Text(title),
          trailing: DropdownButton<String>(
            value: selectedValue,
            items: options.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: onChanged,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 0),
        ),
        const Divider(),
      ],
    );
  }
}

class AddEditTaskPage extends StatefulWidget {
  final Task? task;
  final String defaultPriority;
  final String defaultCategory;

  const AddEditTaskPage({
    super.key,
    this.task,
    required this.defaultPriority,
    required this.defaultCategory,
  });

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCategory = 'Personal 🏡';
  String _selectedPriority = 'Low ⬇️';
  DateTime? _selectedDueDate;
  List<Subtask> _subtasks = [];
  String? _imagePath;

  final List<String> _categories = ['Work 💼', 'Personal 🏡', 'Shopping 🛒', 'Study 📚', 'Health ❤️'];
  final List<String> _priorities = ['Low ⬇️', 'Medium ➡️', 'High ⬆️'];

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descriptionController.text = widget.task!.description;
      _selectedCategory = widget.task!.category;
      _selectedPriority = widget.task!.priority;
      _selectedDueDate = widget.task!.dueDate;
      _subtasks = List.from(widget.task!.subtasks);
      _imagePath = widget.task!.imagePath;
    } else {
      _selectedCategory = widget.defaultCategory;
      _selectedPriority = widget.defaultPriority;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High ⬆️':
        return Colors.red[400]!;
      case 'Medium ➡️':
        return Colors.amber[600]!;
      case 'Low ⬇️':
        return Colors.green[400]!;
      default:
        return Colors.grey;
    }
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final task = widget.task ?? Task(id: const Uuid().v4(), title: _titleController.text.trim(), createdAt: DateTime.now());
      task.title = _titleController.text.trim();
      task.description = _descriptionController.text.trim();
      task.category = _selectedCategory;
      task.priority = _selectedPriority;
      task.dueDate = _selectedDueDate;
      task.subtasks = _subtasks;
      task.imagePath = _imagePath;

      Navigator.pop(context, task);
    }
  }

  Future<void> _pickImage() async {
    final languageService = Provider.of<LanguageService>(context, listen: false);
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(languageService.translate('imagePickingNotSupported'))),
      );
      return;
    }
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imagePath = pickedFile.path;
      });
    }
  }

  void _showSelectionSheet<T>({
    required String title,
    required List<T> options,
    required T selectedValue,
    required Function(T) onSelected,
    required String Function(T) titleBuilder,
    Color Function(T)? colorBuilder,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(title, style: Theme.of(context).textTheme.titleLarge),
            ),
            const Divider(),
            Flexible(
              child: ListView.builder(
                itemCount: options.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final option = options[index];
                  return ListTile(
                    title: Text(
                      titleBuilder(option),
                      style: TextStyle(color: colorBuilder?.call(option)),
                    ),
                    trailing: selectedValue == option
                        ? Icon(Icons.check, color: Theme.of(context).primaryColor)
                        : null,
                    onTap: () {
                      onSelected(option);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task != null ? languageService.translate('editTask') : languageService.translate('addTask')),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: languageService.translate('taskTitle'),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.task_outlined),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return languageService.translate('taskTitle') + ' cannot be empty.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: languageService.translate('description'),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.description_outlined),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              _buildFormTile(
                title: languageService.translate('category'),
                icon: Icons.category_outlined,
                trailingText: _selectedCategory,
                onTap: () {
                  _showSelectionSheet<String>(
                    title: languageService.translate('selectCategory'),
                    options: _categories,
                    selectedValue: _selectedCategory,
                    onSelected: (value) {
                      setState(() => _selectedCategory = value);
                    },
                    titleBuilder: (value) => value,
                  );
                },
              ),
              const SizedBox(height: 16),
              _buildFormTile(
                title: languageService.translate('priority'),
                icon: Icons.flag_outlined,
                trailingText: _selectedPriority,
                trailingTextStyle: TextStyle(color: _getPriorityColor(_selectedPriority), fontWeight: FontWeight.bold),
                onTap: () {
                  _showSelectionSheet<String>(
                    title: languageService.translate('selectPriority'),
                    options: _priorities,
                    selectedValue: _selectedPriority,
                    onSelected: (value) {
                      setState(() => _selectedPriority = value);
                    },
                    titleBuilder: (value) => value,
                    colorBuilder: _getPriorityColor,
                  );
                },
              ),
              const SizedBox(height: 16),
              _buildFormTile(
                title: languageService.translate('dueDate'),
                icon: Icons.calendar_today_outlined,
                trailingText: _selectedDueDate != null ? DateFormat('MMM dd, yyyy', languageService.locale.languageCode).format(_selectedDueDate!) : languageService.translate('notSet'),
                onTap: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: _selectedDueDate ?? DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      _selectedDueDate = pickedDate;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              Text(languageService.translate('subtasks'), style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              _buildSubtasksList(),
              const SizedBox(height: 24),
              Text(languageService.translate('attachments'), style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (_imagePath != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(File(_imagePath!), height: 150, fit: BoxFit.cover),
                ),
                const SizedBox(height: 8),
              ],
              OutlinedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.image_outlined),
                label: Text(_imagePath != null ? languageService.translate('changeImage') : languageService.translate('addImage')),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _saveTask,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.save_outlined),
                label: Text(widget.task != null ? languageService.translate('saveChanges') : languageService.translate('createTask')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormTile({
    required String title,
    required IconData icon,
    required String trailingText,
    TextStyle? trailingTextStyle,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(icon),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(trailingText, style: trailingTextStyle),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSubtasksList() {
    final languageService = Provider.of<LanguageService>(context);
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _subtasks.length + 1,
      itemBuilder: (context, index) {
        if (index == _subtasks.length) {
          return TextButton.icon(
            onPressed: () {
              setState(() => _subtasks.add(Subtask(title: '')));
            },
            icon: const Icon(Icons.add_outlined),
            label: Text(languageService.translate('addSubtask')),
          );
        }
        final subtask = _subtasks[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  initialValue: subtask.title,
                  decoration: InputDecoration(
                    labelText: languageService.translate('subtaskTitle', args: [(index + 1).toString()]),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (value) => subtask.title = value,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () {
                  setState(() => _subtasks.removeAt(index));
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

// --- FEEDBACK FORM WIDGET ---
class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _feedbackController = TextEditingController();

  void _sendFeedback() async {
    if (_formKey.currentState!.validate()) {
      final String name = Uri.encodeComponent(_nameController.text);
      final String email = Uri.encodeComponent(_emailController.text);
      final String feedback = Uri.encodeComponent(_feedbackController.text);

      // --- IMPORTANT: REPLACE WITH YOUR GOOGLE FORM ENTRY IDs ---
      const String formUrl =
          'https://docs.google.com/forms/d/e/1FAIpQLSfp636uG-gqV5vS6p_i5_Q_9N0A4X6_1aB_i5_A/formResponse?usp=pp_url';

      final Uri launchUri = Uri.parse(
        '$formUrl&entry.1000000=${name}&entry.1000001=${email}&entry.1000002=${feedback}',
      );

      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
        if (mounted) {
          // Show a success message but don't pop immediately
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Thank you for your feedback! Opening form in browser...')),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open the form. Please check your internet connection.')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(languageService.translate('feedbackSupport')),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Your Name',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Your Email',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _feedbackController,
                decoration: InputDecoration(
                  labelText: 'Your Feedback',
                  hintText: 'Share your thoughts, suggestions, or report a bug...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.feedback_outlined),
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your feedback';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _sendFeedback,
                icon: const Icon(Icons.send_outlined),
                label: const Text('Send Feedback'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}