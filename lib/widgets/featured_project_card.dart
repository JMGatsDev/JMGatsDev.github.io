import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import 'glass.dart';
import 'links.dart';
import 'project_bits.dart';

/// Card largo para projeto com página própria: celulares à esquerda, texto à
/// direita. Em telas estreitas os celulares ficam em cima.
class FeaturedProjectCard extends StatelessWidget {
  const FeaturedProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 820;
        final phones = project.isSite
            ? _Browsers(project: project)
            : _Phones(
                project: project,
                width: wide ? constraints.maxWidth / 2 : constraints.maxWidth,
              );
        final info = Padding(
          padding: EdgeInsets.all(wide ? 36 : 24),
          child: _Info(project: project),
        );
        return Glass(
          borderColor: scheme.primary.withValues(alpha: 0.55),
          child: wide
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: phones),
                      Expanded(child: info),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [phones, info],
                ),
        );
      },
    );
  }
}

class _Phones extends StatelessWidget {
  const _Phones({required this.project, required this.width});

  final Project project;

  /// Largura do painel (sem LayoutBuilder, que não funciona com IntrinsicHeight).
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final shots = [for (final i in project.cover.take(3)) project.screens[i]];
    // O do meio é um pouco maior e fica mais alto, como numa vitrine.
    final side = ((width - 32) / 3.6).clamp(70.0, 150.0);
    final middle = side * 1.12;
    return Container(
      color: scheme.primary.withValues(alpha: 0.08),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < shots.length; i++)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: side * 0.06),
              child: Transform.translate(
                offset: Offset(0, i == 1 ? -side * 0.12 : side * 0.06),
                child: PhoneFrame(
                  screen: shots[i],
                  width: i == 1 ? middle : side,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Print principal numa janela grande e os outros dois em janelas menores.
class _Browsers extends StatelessWidget {
  const _Browsers({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final shots = [for (final i in project.cover.take(3)) project.screens[i]];
    return Container(
      color: scheme.primary.withValues(alpha: 0.08),
      padding: const EdgeInsets.all(32),
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BrowserFrame(screen: shots.first),
            if (shots.length > 1) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 1; i < shots.length; i++) ...[
                    if (i > 1) const SizedBox(width: 12),
                    Expanded(child: BrowserFrame(screen: shots[i])),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ProjectLabels(project: project),
        const SizedBox(height: 14),
        Text(
          project.title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          project.about ?? project.description,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
        if (project.points.isNotEmpty) ...[
          const SizedBox(height: 16),
          ProjectPoints(points: project.points),
        ],
        const SizedBox(height: 12),
        TagChips(tags: project.tags),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (project.isSite && project.demoUrl != null)
              FilledButton.icon(
                onPressed: () => openLink(project.demoUrl!),
                icon: const Icon(Icons.open_in_new, size: 18),
                label: Text(tr('Ver projeto', 'View project')),
              )
            else if (project.hasPage)
              FilledButton.icon(
                onPressed: () => openProjectPage(context, project),
                icon: const Icon(Icons.arrow_forward, size: 18),
                label: Text(tr('Ver o projeto', 'See the project')),
              ),
            if (project.repoUrl != null)
              TextButton.icon(
                onPressed: () => openLink(project.repoUrl!),
                icon: const Icon(Icons.code, size: 18),
                label: Text(tr('Código', 'Code')),
              ),
          ],
        ),
      ],
    );
  }
}
