class Skill {
  final String name;
  final String level;

  const Skill({
    required this.name,
    required this.level,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String? ?? '',
      level: json['level'] as String? ?? '',
    );
  }
}
