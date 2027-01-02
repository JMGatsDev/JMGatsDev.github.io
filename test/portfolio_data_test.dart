import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/data/portfolio_data.dart';

/// Lê os dados num idioma e volta ao anterior.
T inLanguage<T>(bool en, T Function() read) {
  final before = english.value;
  english.value = en;
  try {
    return read();
  } finally {
    english.value = before;
  }
}

/// Resumo do que não muda entre PT e EN: se diferir, falta tradução.
Object structure() => [
  [
    profile.highlights.length,
    profile.githubUrl,
    profile.linkedinUrl,
    profile.email,
    profile.resumeUrl,
  ],
  [
    for (final e in experiences) [e.bullets.length, e.current],
  ],
  [
    for (final g in skillGroups) [g.icon, g.items.length],
  ],
  [for (final e in education) e.icon],
  [
    for (final p in projects)
      [
        p.slug,
        p.repoUrl,
        p.demoUrl,
        p.icon,
        p.highlight,
        p.cover,
        p.points.length,
        [for (final s in p.screens) s.image],
      ],
  ],
];

void main() {
  test('PT e EN têm a mesma estrutura', () {
    expect(inLanguage(true, structure), inLanguage(false, structure));
  });
}
