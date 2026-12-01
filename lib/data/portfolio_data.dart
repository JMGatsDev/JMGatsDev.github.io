// Todo o conteúdo do portfólio fica aqui.
// Para mudar textos, links ou projetos, edite só este arquivo.

import 'package:flutter/material.dart';

class Profile {
  const Profile({
    required this.name,
    required this.role,
    required this.headline,
    required this.about,
    required this.skills,
    required this.githubUrl,
    this.linkedinUrl,
    this.email,
    this.resumeUrl,
  });

  final String name;
  final String role;
  final String headline;
  final String about;
  final List<String> skills;
  final String githubUrl;
  final String? linkedinUrl;
  final String? email;
  final String? resumeUrl;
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

// TODO(JMGatsDev): preencher link do currículo.
const profile = Profile(
  name: 'João Marcos Gatis',
  role: 'Desenvolvedor Flutter',
  headline: 'Crio apps mobile bonitos, rápidos e bem arquitetados com Flutter.',
  about:
      'Sou desenvolvedor mobile focado em Flutter e Dart. Tenho experiência com '
      'gerenciamento de estado (Bloc, GetX), arquitetura (MVC, Flutter Modular), '
      'consumo de APIs REST com Dio, autenticação com refresh token, Firebase e '
      'bancos locais como Isar. Também já desenvolvi para Android nativo com Java.',
  skills: [
    'Flutter',
    'Dart',
    'Bloc',
    'GetX',
    'Flutter Modular',
    'Firebase',
    'Isar',
    'Dio / REST',
    'Java',
    'Android',
    'Git',
  ],
  githubUrl: 'https://github.com/JMGatsDev',
  linkedinUrl: 'https://www.linkedin.com/in/joaomarcosgatis/',
  email: 'joaodev2001@gmail.com',
  resumeUrl: null,
);

const projects = <Project>[
  Project(
    title: 'Catálogo de Filmes',
    description:
        'Busca rápida de filmes com detalhes de sinopse, elenco e avaliações. '
        'Projeto onde aprofundei o uso do GetX para estado, rotas e ciclo de vida.',
    tags: ['Flutter', 'GetX', 'API REST'],
    repoUrl: 'https://github.com/JMGatsDev/Catalogo-de-Filmes',
    icon: Icons.movie,
    highlight: true,
  ),
  Project(
    title: 'DW Barbershop',
    description:
        'App para barbearias controlarem agendamentos de corte e barba, '
        'quem está trabalhando no dia e o histórico de clientes de cada barbeiro.',
    tags: ['Flutter', 'Agendamento', 'Gestão'],
    repoUrl: 'https://github.com/JMGatsDev/dw_barbershop',
    icon: Icons.content_cut,
    highlight: true,
  ),
  Project(
    title: 'Timer',
    description:
        'Controle de tempo por projeto e tarefa: iniciar, pausar e finalizar '
        'cronômetros, registrar horas e gerar relatórios de produtividade.',
    tags: ['Flutter', 'Modular', 'Bloc', 'Firebase', 'Isar'],
    repoUrl: 'https://github.com/JMGatsDev/timer',
    icon: Icons.timer,
    highlight: true,
  ),
  Project(
    title: 'Vakinha Burger',
    description:
        'App de delivery de hambúrgueres feito na Dart Week, com arquitetura MVC, '
        'Bloc, autenticação com refresh token e consumo de API com Dio.',
    tags: ['Flutter', 'Bloc', 'Dio', 'Auth'],
    repoUrl: 'https://github.com/JMGatsDev/vakinha_app',
    icon: Icons.lunch_dining,
  ),
  Project(
    title: 'Delivery (Android)',
    description:
        'App Android nativo de delivery desenvolvido com Java e Gradle.',
    tags: ['Java', 'Android'],
    repoUrl: 'https://github.com/JMGatsDev/delivery',
    icon: Icons.delivery_dining,
  ),
];
