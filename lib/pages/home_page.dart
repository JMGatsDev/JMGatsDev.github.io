import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../widgets/featured_project_card.dart';
import '../widgets/glass.dart';
import '../widgets/links.dart';
import '../widgets/project_card.dart';
import '../widgets/resume_sections.dart';
import '../widgets/section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _aboutKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final navItems = {
      'Sobre': _aboutKey,
      'Experiência': _experienceKey,
      'Projetos': _projectsKey,
      'Habilidades': _skillsKey,
      'Contato': _contactKey,
    };

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: const GlassBar(),
        titleSpacing: 24,
        title: Text(
          profile.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (isWide)
            for (final item in navItems.entries)
              TextButton(
                onPressed: () => _scrollTo(item.value),
                child: Text(item.key),
              ),
          IconButton(
            tooltip: isDark ? 'Modo claro' : 'Modo escuro',
            onPressed: widget.onToggleTheme,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
          if (!isWide)
            PopupMenuButton<GlobalKey>(
              tooltip: 'Menu',
              icon: const Icon(Icons.menu),
              onSelected: _scrollTo,
              itemBuilder: (_) => [
                for (final item in navItems.entries)
                  PopupMenuItem(value: item.value, child: Text(item.key)),
              ],
            ),
          const SizedBox(width: 12),
        ],
      ),
      body: GlassBackground(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
          child: Column(
            children: [
              const _Hero(),
              Section(
                key: _aboutKey,
                title: 'Sobre mim',
                child: const Reveal(
                  child: Glass(padding: EdgeInsets.all(28), child: _About()),
                ),
              ),
              Section(
                key: _experienceKey,
                title: 'Experiência',
                child: const ExperienceTimeline(),
              ),
              Section(
                key: _projectsKey,
                title: 'Projetos',
                subtitle:
                    'Projetos pessoais e de estudo, com código aberto no GitHub. '
                    'Clique em um card para ver o código.',
                child: const _ProjectsGrid(),
              ),
              Section(
                key: _skillsKey,
                title: 'Habilidades',
                child: const SkillsGrid(),
              ),
              Section(title: 'Formação e cursos', child: const EducationList()),
              Section(
                key: _contactKey,
                title: 'Contato',
                child: const Reveal(
                  child: Glass(padding: EdgeInsets.all(28), child: _Contact()),
                ),
              ),
              const _Footer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = width >= 760 ? 56.0 : 38.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: width >= 760 ? 120 : 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Section.maxWidth),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Olá, eu sou',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  profile.name,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w900,
                    height: 1.05,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  profile.role,
                  style: TextStyle(
                    fontSize: titleSize * 0.5,
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      profile.location,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Text(
                    profile.headline,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: () => openLink(profile.githubUrl),
                      icon: const Icon(Icons.code),
                      label: const Text('Meu GitHub'),
                    ),
                    if (profile.linkedinUrl != null)
                      OutlinedButton.icon(
                        onPressed: () => openLink(profile.linkedinUrl!),
                        icon: const Icon(Icons.work_outline),
                        label: const Text('LinkedIn'),
                      ),
                    if (profile.resumeUrl != null)
                      OutlinedButton.icon(
                        onPressed: () => openLink(profile.resumeUrl!),
                        icon: const Icon(Icons.description_outlined),
                        label: const Text('Currículo'),
                      ),
                  ],
                ),
                const SizedBox(height: 40),
                const HighlightsRow(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _About extends StatelessWidget {
  const _About();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 820),
      child: Text(
        profile.about,
        style: theme.textTheme.bodyLarge?.copyWith(height: 1.7, fontSize: 17),
      ),
    );
  }
}

class _ProjectsGrid extends StatelessWidget {
  const _ProjectsGrid();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 560
            ? 2
            : 1;
        const gap = 20.0;
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        // Projetos no ar (com demoUrl) primeiro, depois destaques, depois a
        // ordem do arquivo de dados.
        int rank(Project p) =>
            (p.demoUrl != null ? 0 : 2) + (p.highlight ? 0 : 1);
        int byRank(Project a, Project b) {
          final r = rank(a) - rank(b);
          return r != 0 ? r : projects.indexOf(a) - projects.indexOf(b);
        }

        final featured = [...projects.where((p) => p.screens.isNotEmpty)]
          ..sort(byRank);
        final sorted = [...projects.where((p) => p.screens.isEmpty)]
          ..sort(byRank);
        return Column(
          children: [
            for (final p in featured) ...[
              Reveal(child: FeaturedProjectCard(project: p)),
              const SizedBox(height: gap),
            ],
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final (i, p) in sorted.indexed)
                  Reveal(
                    delay: Reveal.stagger(i % columns),
                    child: SizedBox(
                      width: cardWidth,
                      child: ProjectCard(project: p),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Contact extends StatelessWidget {
  const _Contact();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quer conversar sobre um projeto ou oportunidade? Me chame:',
          style: theme.textTheme.bodyLarge?.copyWith(fontSize: 17),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (profile.email != null)
              FilledButton.icon(
                onPressed: () => openLink('mailto:${profile.email}'),
                icon: const Icon(Icons.mail_outline),
                label: Text(profile.email!),
              ),
            if (profile.linkedinUrl != null)
              OutlinedButton.icon(
                onPressed: () => openLink(profile.linkedinUrl!),
                icon: const Icon(Icons.work_outline),
                label: const Text('LinkedIn'),
              ),
            OutlinedButton.icon(
              onPressed: () => openLink(profile.githubUrl),
              icon: const Icon(Icons.code),
              label: const Text('GitHub'),
            ),
          ],
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: Text(
        '© ${DateTime.now().year} ${profile.name} · Feito com Flutter 💙',
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
