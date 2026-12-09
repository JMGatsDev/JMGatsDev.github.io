import 'package:flutter/material.dart';

import 'data/portfolio_data.dart';
import 'pages/home_page.dart';
import 'pages/project_page.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  ThemeMode _mode = ThemeMode.system;

  void _toggleTheme(Brightness current) {
    setState(() {
      _mode = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _toggleLanguage() {
    setState(() => english.value = !english.value);
    // Os textos vêm de getters globais e vários widgets são const, que o
    // Flutter não reconstrói sozinho: marca a árvore toda (mantém rolagem).
    void mark(Element e) {
      e.markNeedsBuild();
      e.visitChildren(mark);
    }

    (context as Element).visitChildren(mark);
  }

  ThemeData _theme(Brightness brightness) {
    final base = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0EA5E9),
      brightness: brightness,
    );
    // Texto secundário e bordas mais fortes: o vidro translúcido come contraste.
    final scheme = base.copyWith(
      onSurfaceVariant: Color.lerp(base.onSurfaceVariant, base.onSurface, 0.45),
      outlineVariant: Color.lerp(base.outlineVariant, base.onSurface, 0.2),
      surface: brightness == Brightness.dark
          ? const Color(0xFF0F172A)
          : const Color(0xFFF8FAFC),
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      scaffoldBackgroundColor: scheme.surface,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${profile.name} | ${profile.role}',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _mode,
      // Rotas com hash (/#/projeto/x): funcionam no GitHub Pages sem 404.
      onGenerateRoute: (settings) {
        final slug = settings.name?.startsWith('/projeto/') == true
            ? settings.name!.substring('/projeto/'.length)
            : null;
        final project = projects
            .where((p) => p.hasPage && p.slug == slug)
            .firstOrNull;
        if (project != null) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => ProjectPage(project: project),
          );
        }
        // Só "/" é a home. Devolver null para o resto faz o Flutter descartar
        // rotas intermediárias do link direto (ex.: "/projeto") e endereços
        // desconhecidos, em vez de empilhar várias homes.
        if (settings.name != '/') return null;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => HomePage(
            onToggleTheme: () => _toggleTheme(Theme.of(context).brightness),
            onToggleLanguage: _toggleLanguage,
          ),
        );
      },
    );
  }
}
