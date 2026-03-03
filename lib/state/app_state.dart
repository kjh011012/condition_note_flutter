import 'package:flutter/widgets.dart';

enum UserMode { participant, guardian, coordinator, admin, elder }

class AppState extends ChangeNotifier {
  UserMode _mode = UserMode.participant;
  int _currentDay = 3;
  int _totalDays = 4;
  String _userName = '김영숙';
  bool _elderMode = false;
  final Map<String, Object?> _memoryStore = <String, Object?>{};

  UserMode get mode => _mode;
  int get currentDay => _currentDay;
  int get totalDays => _totalDays;
  String get userName => _userName;
  bool get elderMode => _elderMode;

  Object? readMemory(String key) => _memoryStore[key];

  void writeMemory(String key, Object? value) {
    _memoryStore[key] = value;
    notifyListeners();
  }

  void setMode(UserMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    notifyListeners();
  }

  void setElderMode(bool value) {
    if (_elderMode == value) return;
    _elderMode = value;
    if (_elderMode) {
      _mode = UserMode.elder;
    } else if (_mode == UserMode.elder) {
      _mode = UserMode.participant;
    }
    notifyListeners();
  }

  void setCurrentDay(int value) {
    if (_currentDay == value) return;
    _currentDay = value;
    notifyListeners();
  }

  void setTotalDays(int value) {
    if (_totalDays == value) return;
    _totalDays = value;
    notifyListeners();
  }

  void setUserName(String value) {
    if (_userName == value) return;
    _userName = value;
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final AppStateScope? scope = context
        .dependOnInheritedWidgetOfExactType<AppStateScope>();
    if (scope == null || scope.notifier == null) {
      throw FlutterError('AppStateScope is missing in widget tree.');
    }
    return scope.notifier!;
  }
}
