import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../widgets/glass.dart';
import '../widgets/links.dart';
import '../widgets/project_bits.dart';
import '../widgets/section.dart';

/// Página de um projeto: apresentação, destaques técnicos e todas as telas.
class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: const GlassBar(),
        // Aberta direto pelo link não há página anterior: o botão leva à home.
        leading: IconButton(
          tooltip: tr('Voltar', 'Back'),
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).canPop()
              ? Navigator.of(context).pop()
              : Navigator.of(context).pushReplacementNamed('/'),
        ),
        title: Text(
          profile.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: GlassBackground(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Section.maxWidth),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 64),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProjectLabels(project: project),
                    const SizedBox(height: 14),
                    Text(
                      project.title,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: Text(
                        project.about ?? project.description,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.7,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TagChips(tags: project.tags),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (project.repoUrl != null)
                          FilledButton.icon(
                            onPressed: () => openLink(project.repoUrl!),
                            icon: const Icon(Icons.code, size: 18),
                            label: Text(tr('Ver o código', 'View code')),
                          ),
                        if (project.demoUrl != null)
                          OutlinedButton.icon(
                            onPressed: () => openLink(project.demoUrl!),
                            icon: const Icon(
                              Icons.play_circle_outline,
                              size: 18,
                            ),
                            label: Text(tr('Ver projeto', 'View project')),
                          ),
                      ],
                    ),
                    if (project.points.isNotEmpty) ...[
                      const SizedBox(height: 48),
                      _Heading(
                        tr('Destaques técnicos', 'Technical highlights'),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: ProjectPoints(points: project.points),
                      ),
                    ],
                    const SizedBox(height: 48),
                    _Heading(tr('Telas', 'Screens')),
                    _ScreensGrid(screens: project.screens),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _ScreensGrid extends StatelessWidget {
  const _ScreensGrid({required this.screens});

  final List<ProjectScreen> screens;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 4
            : constraints.maxWidth >= 560
            ? 3
            : 2;
        const gap = 24.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: 36,
          children: [
            for (var i = 0; i < screens.length; i++)
              SizedBox(
                width: width,
                child: Column(
                  children: [
                    PhoneFrame(screen: screens[i], width: width * 0.9),
                    const SizedBox(height: 14),
                    Text(
                      '${i + 1}. ${screens[i].caption}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
