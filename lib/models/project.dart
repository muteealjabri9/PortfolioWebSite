class ProjectUrl {
  final String name;
  final String url;

  const ProjectUrl({
    required this.name,
    required this.url,
  });

  factory ProjectUrl.fromJson(Map<String, dynamic> json) {
    return ProjectUrl(
      name: json['name'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );
  }
}

class ProjectTechnology {
  final String name;
  final String icon;

  const ProjectTechnology({
    required this.name,
    required this.icon,
  });

  factory ProjectTechnology.fromJson(Map<String, dynamic> json) {
    return ProjectTechnology(
      name: json['name'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
    );
  }
}

class Project {
  final String name;
  final String image;
  final bool isFeatured;
  final String description;
  final List<ProjectUrl> urls;
  final List<ProjectTechnology> technologies;
  final List<String> tags;
  final String year;

  const Project({
    required this.name,
    required this.image,
    required this.isFeatured,
    required this.description,
    required this.urls,
    required this.technologies,
    required this.tags,
    required this.year,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    final urlsList = json['urls'] as List<dynamic>?;
    final techList = json['technologies'] as List<dynamic>?;
    final tagsList = json['tags'] as List<dynamic>?;
    return Project(
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      isFeatured: json['is_featured'] as bool? ?? false,
      description: json['description'] as String? ?? '',
      urls: urlsList
              ?.map((e) => ProjectUrl.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      technologies: techList
              ?.map((e) =>
                  ProjectTechnology.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      tags: tagsList?.map((e) => e as String).toList() ?? [],
      year: json['year'] as String? ?? '',
    );
  }
}
