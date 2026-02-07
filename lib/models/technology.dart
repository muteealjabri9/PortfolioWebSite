class Technology {
  final String name;
  final String icon;
  final String level;

  const Technology({
    required this.name,
    required this.icon,
    required this.level,
  });

  factory Technology.fromJson(Map<String, dynamic> json) {
    return Technology(
      name: json['name'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
      level: json['level'] as String? ?? '',
    );
  }
}
