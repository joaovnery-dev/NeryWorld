class ChangeTheme {
  bool isDarkMode;

  ChangeTheme({required this.isDarkMode});

  Map<String, dynamic> toMap() {
    return {'isDarkMode': isDarkMode};
  }

  factory ChangeTheme.fromMap(Map<String, dynamic> map) {
    return ChangeTheme(isDarkMode: map['isDarkMode'] ?? false);
  }
}
