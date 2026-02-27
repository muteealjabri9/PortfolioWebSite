class Company {
  final String name;
  final String position;
  final String description;
  final String year;

  const Company({
    required this.name,
    required this.position,
    required this.description,
    required this.year,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      name: json['name'] as String? ?? '',
      position: json['position'] as String? ?? '',
      year: json['year'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }
}

class Experience {
  final List<Company> companies;

  const Experience({required this.companies});

  factory Experience.fromJson(Map<String, dynamic> json) {
    final list = json['companies'] as List<dynamic>?;
    return Experience(
      companies: list
              ?.map((e) => Company.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
