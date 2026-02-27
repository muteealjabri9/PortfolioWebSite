import 'package:flutter/material.dart';

import '../models/education.dart';
import '../models/experience.dart';
import '../models/portfolio_data.dart';
import '../models/skill.dart';
import '../models/technology.dart';
import '../widgets/animate_when_visible.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_container.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.data});

  final PortfolioData data;

  static const double _subsectionSpacing = 28;

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    final experienceEducation = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimateWhenVisible(
          durationMs: 400,
          child: const _SubsectionTitle(title: 'Experience'),
        ),
        SizedBox(height: _subsectionSpacing),
        ...data.experience.companies.toList().asMap().entries.map((entry) {
          return AnimateWhenVisible(
            delayMs: 100 + (entry.key * 70),
            durationMs: 350,
            child: _ExperienceCard(company: entry.value),
          );
        }),
        SizedBox(height: _subsectionSpacing * 1.5),
        AnimateWhenVisible(
          delayMs: 100 + (data.experience.companies.length * 70) + 100,
          durationMs: 400,
          child: const _SubsectionTitle(title: 'Education'),
        ),
        SizedBox(height: _subsectionSpacing),
        ...data.education.schools.toList().asMap().entries.map((entry) {
          return AnimateWhenVisible(
            delayMs: 200 + (data.experience.companies.length * 70) + (entry.key * 70),
            durationMs: 350,
            child: _EducationCard(school: entry.value),
          );
        }),
      ],
    );

    final skillsTechnologies = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimateWhenVisible(
          durationMs: 400,
          child: const _SubsectionTitle(title: 'Skills'),
        ),
        SizedBox(height: _subsectionSpacing),
        ...data.skills.toList().asMap().entries.map((entry) {
          return AnimateWhenVisible(
            delayMs: 100 + (entry.key * 80),
            durationMs: 400,
            child: _AnimatedSkillRow(skill: entry.value),
          );
        }),
        SizedBox(height: _subsectionSpacing * 1.5),
        AnimateWhenVisible(
          delayMs: 100 + (data.skills.length * 80) + 100,
          durationMs: 400,
          child: const _SubsectionTitle(title: 'Technologies'),
        ),
        SizedBox(height: _subsectionSpacing),
        _TechnologiesWrap(technologies: data.technologies),
      ],
    );

    Widget content;
    if (responsive.isWeb) {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: experienceEducation),
          const SizedBox(width: 32),
          Expanded(child: skillsTechnologies),
        ],
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          experienceEducation,
          skillsTechnologies,
        ],
      );
    }

    return SectionContainer(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
           // const SizedBox(height: 10),
            // AnimateWhenVisible(
            //   durationMs: 450,
            //   slideBegin: 0.15,
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     mainAxisSize: MainAxisSize.min,
            //     children: [
            //       Text(
            //         'About me',
            //         style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            //               fontWeight: FontWeight.bold,
            //             ),
            //       ),
            //       if (data.personalInfo.tagline.isNotEmpty) ...[
            //         const SizedBox(height: 4),
            //         Text(
            //           data.personalInfo.tagline,
            //           style: Theme.of(context).textTheme.titleMedium?.copyWith(
            //                 color: Theme.of(context).colorScheme.primary,
            //               ),
            //         ),
            //       ],
            //       const SizedBox(height: 8),
            //       Text(
            //         'Experience, education, skills, and technologies.',
            //         style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            //               color: Theme.of(context).colorScheme.onSurfaceVariant,
            //             ),
            //       ),
            //     ],
            //   ),
            // ),
           // SizedBox(height: _subsectionSpacing * 2),
            content,
          //  const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _SubsectionTitle extends StatelessWidget {
  const _SubsectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.company});

  final Company company;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              company.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              company.position,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              company.description,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant
              ),
            ),
            const SizedBox(height: 4),
            if (company.year.isNotEmpty)
              Text(
                company.year,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard({required this.school});

  final School school;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              school.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              school.degree,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (school.year.isNotEmpty)
              Text(
                school.year,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
          ],
        ),
      ),
    );
  }
}

double _parseSkillLevel(String level) {
  final trimmed = level.trim();
  if (trimmed.isEmpty) return 0;
  final numMatch = RegExp(r'(\d+(?:\.\d+)?)').firstMatch(trimmed);
  if (numMatch == null) return 0;
  final value = double.tryParse(numMatch.group(1) ?? '') ?? 0;
  if (trimmed.contains('%')) return (value.clamp(0, 100)) / 100;
  return value.clamp(0.0, 1.0);
}

/// Skill row with progress bar that animates from 0 to target when first built.
class _AnimatedSkillRow extends StatelessWidget {
  const _AnimatedSkillRow({required this.skill});

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    final endProgress = _parseSkillLevel(skill.level);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skill.name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Text(
                skill.level,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: endProgress),
            duration: const Duration(milliseconds: 550),
            curve: Curves.easeOut,
            builder: (context, value, _) {
              return LinearProgressIndicator(
                value: value,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
                backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TechnologiesWrap extends StatelessWidget {
  const _TechnologiesWrap({required this.technologies});

  final List<Technology> technologies;

  @override
  Widget build(BuildContext context) {
    if (technologies.isEmpty) {
      return Text(
        '—',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      );
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: technologies
          .toList()
          .asMap()
          .entries
          .map(
            (entry) => AnimateWhenVisible(
              delayMs: 50 * entry.key,
              durationMs: 300,
              useScale: true,
              scaleBegin: 0.8,
              child: Chip(
                label: Text(
                  entry.value.level.isNotEmpty
                      ? '${entry.value.name} (${entry.value.level})'
                      : entry.value.name,
                ),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
