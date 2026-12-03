import 'package:flutter/material.dart';

/// Bloco de conteúdo centralizado com título, usado em cada parte da página.
/// O título entra pela esquerda e a barra cresce quando a seção aparece.
class Section extends StatelessWidget {
  const Section({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
  });

  static const maxWidth = 1100.0;

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxWidth),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Reveal(
                  offset: const Offset(-80, 0),
                  child: Text(
                    title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Reveal(
                  delay: const Duration(milliseconds: 150),
                  offset: Offset.zero,
                  builder: (t, child) => Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: 1,
                    child: SizedBox(width: 48 * t, child: child),
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 16),
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                if (subtitle != null) ...[
                  Reveal(
                    delay: const Duration(milliseconds: 200),
                    offset: const Offset(0, 20),
                    child: Text(
                      subtitle!,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ] else
                  const SizedBox(height: 8),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Anima o filho para a posição final (fade + deslize) na primeira vez que
/// ele entra na tela ao rolar. Use `delay` para montar itens em cascata.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offset = const Offset(0, 60),
    this.builder,
  });

  /// Atraso em cascata para o item [index] de uma lista ou grade.
  static Duration stagger(int index) =>
      Duration(milliseconds: 100 * (index % 4));

  final Widget child;
  final Duration delay;

  /// De onde o filho parte, em pixels, até chegar na posição final.
  final Offset offset;

  /// Animação extra, além do fade: recebe o progresso de 0 a 1.
  final Widget Function(double t, Widget child)? builder;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );
  late final _curve = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  ScrollPosition? _position;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _started = true;
      _controller.value = 1;
    }
    _position?.removeListener(_onScroll);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_onScroll);
    _onScroll();
  }

  @override
  void dispose() {
    _position?.removeListener(_onScroll);
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  // Mede depois do quadro: num salto grande de rolagem a posição na tela só
  // fica certa após o layout, e não haveria outro evento para conferir.
  void _onScroll() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());

  void _check() {
    if (_started || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * 0.9) {
      _started = true;
      _position?.removeListener(_onScroll);
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _curve,
      child: widget.child,
      builder: (context, child) {
        final t = _curve.value;
        child = widget.builder?.call(t, child!) ?? child!;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: widget.offset * (1 - t),
            child: child,
          ),
        );
      },
    );
  }
}
