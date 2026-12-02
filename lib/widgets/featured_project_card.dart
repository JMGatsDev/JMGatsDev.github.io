import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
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
        final phones = _Phones(
          project: project,
          width: wide ? constraints.maxWidth / 2 : constraints.maxWidth,
        );
        final info = Padding(
          padding: EdgeInsets.all(wide ? 36 : 24),
          child: _Info(project: project),
        );
        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: scheme.primary.withValues(alpha: 0.45),
              width: 1.5,
            ),
          ),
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
            FilledButton.icon(
              onPressed: () => openProjectPage(context, project),
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: const Text('Ver o projeto'),
            ),
            TextButton.icon(
              onPressed: () => openLink(project.repoUrl),
              icon: const Icon(Icons.code, size: 18),
              label: const Text('Código'),
            ),
          ],
        ),
      ],
    );
  }
}
