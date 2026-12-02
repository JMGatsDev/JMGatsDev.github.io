// Todo o conteúdo do portfólio fica aqui.
// Para mudar textos, links ou projetos, edite só este arquivo.

import 'package:flutter/material.dart';

class Profile {
  const Profile({
    required this.name,
    required this.role,
    required this.headline,
    required this.location,
    required this.about,
    required this.highlights,
    required this.githubUrl,
    this.linkedinUrl,
    this.email,
    this.resumeUrl,
  });

  final String name;
  final String role;
  final String headline;
  final String location;
  final String about;

  /// Números/destaques curtos exibidos no topo (ex.: "5+ | anos com Flutter").
  final List<Highlight> highlights;
  final String githubUrl;
  final String? linkedinUrl;
  final String? email;
  final String? resumeUrl;
}

class Highlight {
  const Highlight(this.value, this.label);

  final String value;
  final String label;
}

class Experience {
  const Experience({
    required this.company,
    required this.role,
    required this.period,
    required this.bullets,
    this.current = false,
  });

  final String company;
  final String role;
  final String period;
  final List<String> bullets;
  final bool current;
}

class SkillGroup {
  const SkillGroup(this.title, this.icon, this.items);

  final String title;
  final IconData icon;
  final List<String> items;
}

class Education {
  const Education({
    required this.title,
    required this.institution,
    required this.period,
    required this.icon,
  });

  final String title;
  final String institution;
  final String period;
  final IconData icon;
}

class Project {
  const Project({
    required this.title,
    required this.description,
    required this.tags,
    required this.repoUrl,
    required this.icon,
    this.demoUrl,
    this.highlight = false,
  });

  final String title;
  final String description;
  final List<String> tags;
  final String repoUrl;

  /// Ícone do Material que representa o projeto no card.
  final IconData icon;

  /// Link da versão web do app (GitHub Pages), quando existir.
  final String? demoUrl;

  /// Projetos em destaque aparecem primeiro e com a borda colorida.
  final bool highlight;
}

// TODO(JMGatsDev): preencher link do currículo (resumeUrl).
const profile = Profile(
  name: 'João Marcos Gatis',
  role: 'Desenvolvedor Mobile Flutter',
  headline:
      'Mais de 5 anos criando apps Flutter para Android e iOS, '
      'da arquitetura à publicação na Google Play e na App Store.',
  location: 'Salvador – BA',
  about:
      'Sou desenvolvedor mobile com mais de 5 anos de experiência em Flutter e '
      'Dart, atuando no ciclo completo de aplicativos Android e iOS. Trabalho com '
      'Clean Architecture, MVVM e BLoC/Cubit, integração de APIs REST, Firebase e '
      'Google Maps, e já migrei apps Android nativos (Java) para Flutter.\n\n'
      'No dia a dia, atuo em times ágeis, faço code review, apoio desenvolvedores '
      'juniores e participo do levantamento de requisitos diretamente com clientes, '
      'transformando necessidades de negócio em funcionalidades do app.',
  highlights: [
    Highlight('5+', 'anos com Flutter'),
    Highlight('Android + iOS', 'uma base de código'),
    Highlight('Play + App Store', 'apps publicados'),
  ],
  githubUrl: 'https://github.com/JMGatsDev',
  linkedinUrl: 'https://www.linkedin.com/in/joaomarcosgatis/',
  email: 'joaodev2001@gmail.com',
  resumeUrl: null,
);

const experiences = <Experience>[
  Experience(
    company: 'Solos Brasil',
    role: 'Desenvolvedor Mobile Flutter',
    period: 'Mar/2021 – Atual',
    current: true,
    bullets: [
      'Desenvolvo e mantenho apps Flutter para Android e iOS, da arquitetura à '
          'publicação nas lojas, para clientes de marketplace de serviços e coleta '
          'de dados operacional.',
      'Contribuo nas decisões de arquitetura (MVVM + BLoC, Flutter Modular, '
          'Provider) e na definição dos padrões de código do time.',
      'Faço code review dos pull requests, garantindo Clean Code, SOLID e a '
          'arquitetura definida, e apoio o desenvolvimento de devs juniores.',
      'Desenvolvi a busca de prestadores de serviço por geolocalização com Google '
          'Maps e APIs REST, funcionalidade central de um app de marketplace.',
      'Integrei Firebase (Auth, Cloud Messaging e Storage) para autenticação, '
          'notificações push e upload de arquivos.',
      'Internacionalizei um app para 3 idiomas (l10n), preparando-o para outros mercados.',
      'Participo do levantamento de requisitos com clientes e trabalho em sprints '
          'com Scrum/Kanban.',
    ],
  ),
  Experience(
    company: 'Horizon – Inovação e Tecnologia',
    role: 'Desenvolvedor Mobile Flutter/Android (Freelancer)',
    period: 'Set/2024 – Mar/2025',
    bullets: [
      'Migrei apps Android nativos (Java) para Flutter, unificando Android e iOS '
          'em uma única base de código.',
      'Mantive em produção o app ACE, legado em Java, corrigindo bugs críticos '
          'e melhorando a estabilidade.',
    ],
  ),
];

const skillGroups = <SkillGroup>[
  SkillGroup('Mobile', Icons.smartphone, [
    'Flutter',
    'Dart',
    'Android nativo (Java)',
    'iOS (via Flutter)',
  ]),
  SkillGroup('Arquitetura', Icons.account_tree_outlined, [
    'Clean Architecture',
    'MVVM',
    'MVC',
    'SOLID',
    'Clean Code',
  ]),
  SkillGroup('Gerência de estado', Icons.sync_alt, [
    'BLoC/Cubit',
    'Provider',
    'Flutter Modular',
    'GetX',
    'Riverpod',
  ]),
  SkillGroup('Integrações', Icons.hub_outlined, [
    'APIs REST',
    'Google Maps API',
    'Firebase Auth',
    'Cloud Messaging',
    'Firebase Storage',
    'Internacionalização (l10n)',
  ]),
  SkillGroup('Ferramentas e processos', Icons.build_outlined, [
    'Git',
    'GitLab',
    'Code review',
    'Scrum',
    'Kanban',
    'Google Play e App Store',
  ]),
  SkillGroup('Idiomas', Icons.translate, [
    'Português (nativo)',
    'Inglês (intermediário)',
  ]),
];

const education = <Education>[
  Education(
    title: 'Bacharelado em Engenharia de Software',
    institution: 'UCSal – Universidade Católica do Salvador',
    period: '2019 – 2025',
    icon: Icons.school_outlined,
  ),
  Education(
    title: 'Academia do Flutter',
    institution: 'Curso',
    period: '2024',
    icon: Icons.workspace_premium_outlined,
  ),
  Education(
    title: 'Criação de Apps Android/iOS/Web com Flutter',
    institution: 'Udemy',
    period: '2021',
    icon: Icons.workspace_premium_outlined,
  ),
];

const projects = <Project>[
  Project(
    title: 'Catálogo de Filmes',
    description:
        'Filmes populares e mais bem avaliados da API do TMDB, com busca, filtro '
        'por gênero, login Google e favoritos no Firestore.',
    tags: ['Flutter', 'GetX', 'Firebase', 'API REST'],
    repoUrl: 'https://github.com/JMGatsDev/Catalogo-de-Filmes',
    icon: Icons.movie,
    highlight: true,
  ),
  Project(
    title: 'DW Barbershop',
    description:
        'Gestão de barbearia: cadastro, busca e edição da equipe, agenda de '
        'cada barbeiro e agendamento de clientes, com perfis de administrador '
        'e colaborador.',
    tags: ['Flutter', 'Riverpod', 'MVVM', 'Dio'],
    repoUrl: 'https://github.com/JMGatsDev/dw_barbershop',
    icon: Icons.content_cut,
    highlight: true,
  ),
  Project(
    title: 'Job Timer',
    description:
        'Controle de horas por projeto e task, com gráfico de horas usadas × '
        'estimadas e dados salvos offline no aparelho.',
    tags: ['Flutter', 'Modular', 'Bloc', 'Isar', 'Firebase'],
    repoUrl: 'https://github.com/JMGatsDev/timer',
    icon: Icons.timer,
    highlight: true,
  ),
  Project(
    title: 'Vakinha Burger',
    description:
        'App de delivery de hambúrgueres feito na Dart Week: login, cardápio da API, '
        'detalhe com quantidade e sacola com total. MVC com Cubit, Provider e Dio.',
    tags: ['Flutter', 'Cubit', 'Provider', 'Dio'],
    repoUrl: 'https://github.com/JMGatsDev/vakinha_app',
    icon: Icons.lunch_dining,
  ),
  Project(
    title: 'Delivery (Android)',
    description:
        'App Android nativo em Java, em desenvolvimento. Já tem o cadastro de '
        'usuário com Firebase Auth; login, cardápio e pedidos são os próximos passos.',
    tags: ['Java', 'Android', 'Firebase Auth'],
    repoUrl: 'https://github.com/JMGatsDev/delivery',
    icon: Icons.delivery_dining,
  ),
];
