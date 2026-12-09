import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import 'glass.dart';
import 'links.dart';
import 'project_bits.dart';

class ProjectCard extends StatefulWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final link = p.repoUrl ?? p.demoUrl;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
        child: Glass(
          radius: 16,
          borderColor: p.highlight || _hover
              ? scheme.primary.withValues(alpha: _hover ? 0.9 : 0.55)
              : null,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: link == null ? null : () => openLink(link),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            p.icon,
                            color: scheme.onPrimaryContainer,
                            size: 28,
                          ),
                        ),
                        const Spacer(),
                        if (p.highlight)
                          Text(
                            tr('DESTAQUE', 'FEATURED'),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      p.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 96,
                      child: Text(
                        p.description,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TagChips(tags: p.tags),
                    const SizedBox(height: 20),
                    Wrap(
                      children: [
                        if (p.repoUrl != null)
                          TextButton.icon(
                            onPressed: () => openLink(p.repoUrl!),
                            icon: const Icon(Icons.code, size: 18),
                            label: Text(tr('Código', 'Code')),
                          ),
                        if (p.demoUrl != null)
                          TextButton.icon(
                            onPressed: () => openLink(p.demoUrl!),
                            icon: const Icon(Icons.open_in_new, size: 18),
                            label: Text(tr('Ver projeto', 'View project')),
                          ),
                      ],
                    ),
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
