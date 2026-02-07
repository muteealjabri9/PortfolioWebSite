class School {
  final String name;
  final String degree;
  final String year;

  const School({
    required this.name,
    required this.degree,
    required this.year,
  });

  factory School.fromJson(Map<String, dynamic> json) {
    return School(
      name: json['name'] as String? ?? '',
      degree: json['degree'] as String? ?? '',
      year: json['year'] as String? ?? '',
    );
  }
}

class Education {
  final List<School> schools;

  const Education({required this.schools});

  factory Education.fromJson(Map<String, dynamic> json) {
    final list = json['schools'] as List<dynamic>?;
    return Education(
      schools: list
              ?.map((e) => School.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
