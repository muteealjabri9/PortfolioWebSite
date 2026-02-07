import 'personal_info.dart';
import 'education.dart';
import 'experience.dart';
import 'skill.dart';
import 'technology.dart';
import 'project.dart';

class PortfolioData {
  final PersonalInfo personalInfo;
  final Education education;
  final Experience experience;
  final List<Skill> skills;
  final List<Technology> technologies;
  final List<Project> projects;

  const PortfolioData({
    required this.personalInfo,
    required this.education,
    required this.experience,
    required this.skills,
    required this.technologies,
    required this.projects,
  });

  factory PortfolioData.fromJson(Map<String, dynamic> json) {
    final skillsList = json['skills'] as List<dynamic>?;
    final techList = json['technologies'] as List<dynamic>?;
    final projectsList = json['projects'] as List<dynamic>?;
    return PortfolioData(
      personalInfo: PersonalInfo.fromJson(
        json['personal_info'] as Map<String, dynamic>? ?? {},
      ),
      education: Education.fromJson(
        json['education'] as Map<String, dynamic>? ?? {},
      ),
      experience: Experience.fromJson(
        json['experience'] as Map<String, dynamic>? ?? {},
      ),
      skills: skillsList
              ?.map((e) => Skill.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      technologies: techList
              ?.map((e) => Technology.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      projects: projectsList
              ?.map((e) => Project.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
