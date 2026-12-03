import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

/// Painel de vidro fosco: desfoca o que está atrás, preenchimento translúcido
/// e borda clara para destacar o recorte.
class Glass extends StatelessWidget {
  const Glass({
    super.key,
    required this.child,
    this.radius = 20,
    this.padding,
    this.borderColor,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;

  /// Cor da borda; por padrão um brilho branco que acompanha o tema.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final r = BorderRadius.circular(radius);
    return ClipRRect(
      borderRadius: r,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: r,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: dark
                  ? [
                      Colors.white.withValues(alpha: 0.12),
                      Colors.white.withValues(alpha: 0.04),
                    ]
                  : [
                      Colors.white.withValues(alpha: 0.42),
                      Colors.white.withValues(alpha: 0.14),
                    ],
            ),
            border: Border.all(
              color:
                  borderColor ??
                  Colors.white.withValues(alpha: dark ? 0.18 : 0.75),
              width: 1.2,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Fundo fixo com manchas de luz nas cores do tema, para o vidro ter o que
/// desfocar. Fica parado enquanto o conteúdo rola por cima.
class GlassBackground extends StatelessWidget {
  const GlassBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = scheme.brightness == Brightness.dark;
    // No claro as manchas são mais fortes e o fundo levemente tingido de azul:
    // sem cor atrás, o vidro claro some no branco.
    final a = dark ? 0.45 : 0.6;
    final base = dark
        ? scheme.surface
        : Color.lerp(scheme.surface, scheme.primary, 0.22)!;
    return Stack(
      children: [
        Positioned.fill(child: ColoredBox(color: base)),
        Positioned(
          top: -180,
          left: -160,
          child: _Blob(color: scheme.primary.withValues(alpha: a), size: 620),
        ),
        Positioned(
          top: 220,
          right: -220,
          child: _Blob(color: scheme.tertiary.withValues(alpha: a), size: 560),
        ),
        Positioned(
          bottom: -240,
          left: 80,
          child: _Blob(
            color: scheme.primary.withValues(alpha: a * 0.8),
            size: 600,
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}

/// Fundo da AppBar em vidro (usar em `flexibleSpace`).
class GlassBar extends StatelessWidget {
  const GlassBar({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.surface.withValues(alpha: 0.55),
            border: Border(
              bottom: BorderSide(
                color: scheme.onSurface.withValues(alpha: 0.12),
              ),
            ),
          ),
          // Sem filho a caixa encolhe para altura 0 dentro da AppBar.
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
