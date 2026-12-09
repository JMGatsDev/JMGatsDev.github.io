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
    this.repoUrl,
    required this.icon,
    this.demoUrl,
    this.highlight = false,
    this.screens = const [],
    this.slug,
    this.category,
    this.status,
    this.about,
    this.points = const [],
    this.cover = const [],
  });

  final String title;
  final String description;
  final List<String> tags;

  /// Sem ele, o botão "Código" some (ex.: repositório de terceiros).
  final String? repoUrl;

  /// Ícone do Material que representa o projeto no card.
  final IconData icon;

  /// Link da versão web do app (GitHub Pages), quando existir.
  final String? demoUrl;

  /// Projetos em destaque aparecem primeiro e com a borda colorida.
  final bool highlight;

  /// Prints do app, na ordem em que aparecem na página do projeto.
  /// Projeto com prints ganha card grande; com `slug`, também página própria.
  final List<ProjectScreen> screens;

  /// Endereço da página do projeto: `/#/projeto/<slug>`.
  final String? slug;

  /// Linha pequena acima do título no card grande (ex.: "PROJETO PESSOAL · ...").
  final String? category;

  /// Selo de situação no card grande (ex.: "ATUALIZADO EM 2026").
  final String? status;

  /// Texto mais longo do card grande e da página. Sem ele, usa `description`.
  final String? about;

  /// Destaques técnicos, em tópicos.
  final List<String> points;

  /// Índices de `screens` mostrados como celulares no card grande (até 3).
  final List<int> cover;

  bool get hasPage => slug != null && screens.isNotEmpty;

  /// Card grande sem página própria é um site: prints em janela de
  /// navegador e o botão leva direto ao `demoUrl`.
  bool get isSite => screens.isNotEmpty && slug == null;
}

class ProjectScreen {
  const ProjectScreen(this.image, this.caption);

  /// Caminho do asset (declarado no pubspec.yaml).
  final String image;
  final String caption;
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
      'Desenvolvo a busca de prestadores de serviço por geolocalização com Google '
          'Maps e APIs REST, funcionalidade central de um app de marketplace.',
      'Integro Firebase (Auth, Cloud Messaging e Storage) para autenticação, '
          'notificações push e upload de arquivos.',
      'Internacionalizo apps com l10n, como um app disponível em 3 idiomas, '
          'preparando-os para outros mercados.',
      'Participo do levantamento de requisitos com clientes e trabalho em sprints '
          'com Scrum/Kanban.',
    ],
  ),
  Experience(
    company: 'Horizon – Inovação e Tecnologia',
    role: 'Desenvolvedor Mobile Flutter/Android (Freelancer)',
    period: 'Out/2024 – Mar/2025',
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
    slug: 'barbershop',
    category: 'PROJETO PESSOAL · GESTÃO DE BARBEARIAS',
    status: 'ATUALIZADO EM 2026',
    about:
        'App para o dono da barbearia organizar a equipe e a agenda: ele '
        'cadastra a barbearia e os colaboradores, cada barbeiro tem a própria '
        'agenda e os clientes são agendados nos horários livres. Começou na '
        'Dart Week e foi atualizado para o Flutter 3.47 e o Riverpod 3, '
        'ganhando busca, edição, exclusão e um visual novo.',
    points: [
      'MVVM com Riverpod 3 e geração de código: cada tela tem screen, view '
          'model e state',
      'Erros tratados com um Either próprio e token de acesso injetado nas '
          'requisições por um interceptor do Dio',
      'Dois perfis de acesso (administrador e colaborador), agenda em '
          'calendário com Syncfusion e API local que sobe junto com o app',
    ],
    cover: [2, 4, 5],
    screens: [
      ProjectScreen(
        'assets/projetos/barbershop/1_login.jpg',
        'Login com e-mail e senha, para administrador ou colaborador.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/2_criar_conta.jpg',
        'Cadastro do administrador. Em seguida ele cadastra a barbearia, '
            'com os dias e horários de funcionamento.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/3_home_adm.jpg',
        'Home do administrador: equipe com busca, edição e exclusão, e '
            'atalhos para agendar um cliente ou ver a agenda de cada um.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/4_editar_colaborador.jpg',
        'Edição do colaborador: dados, dias e horários de atendimento.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/5_agendar_cliente.jpg',
        'Agendamento: nome do cliente, data no calendário e um horário '
            'livre do colaborador.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/6_agenda.jpg',
        'Agenda do colaborador em visualização de calendário.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/7_detalhe_agendamento.jpg',
        'Ao tocar num horário da agenda, aparecem o cliente, a data e a hora.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/8_home_colaborador.jpg',
        'Home do colaborador: quantos clientes ele tem hoje e atalhos para '
            'agendar e ver a própria agenda.',
      ),
    ],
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
    title: 'Nordeste Jiu-Jitsu',
    description:
        'Site da equipe do Sensei Marcos Alemão, onde sou colaborador: '
        'contato, horários e galeria de eventos, com deploy automático.',
    tags: ['Astro', 'TypeScript', 'GitHub Actions', 'GitHub Pages'],
    icon: Icons.sports_martial_arts,
    demoUrl: 'https://senseimarcosalemaonordestejiujitsu.github.io/',
    category: 'COLABORAÇÃO · SITE DE EQUIPE DE JIU-JITSU',
    status: 'NO AR',
    about:
        'Site da equipe MMA Nordeste Jiu-Jitsu, do Sensei Marcos Alemão, em '
        'Salvador, onde atuo como colaborador. Reúne apresentação, treinos, '
        'contato e uma galeria com as fotos dos eventos da equipe.',
    points: [
      'Feito em Astro, com deploy no GitHub Pages por GitHub Actions a cada '
          'push na main',
      'Cada evento é uma pasta de fotos: o nome (AAAA-MM-...) define a data '
          'e a ordem, sem precisar mexer no código',
      'WhatsApp, Instagram, endereço e horários ficam num JSON que dá para '
          'editar pelo próprio GitHub, e um script reduz as fotos antes do envio',
    ],
    cover: [0, 1, 2],
    screens: [
      ProjectScreen(
        'assets/projetos/sensei/1_inicio.jpg',
        'Início: apresentação da equipe e atalhos para a aula experimental '
            'e os horários.',
      ),
      ProjectScreen(
        'assets/projetos/sensei/2_eventos.jpg',
        'Galeria de eventos, montada a partir das pastas de fotos.',
      ),
      ProjectScreen(
        'assets/projetos/sensei/3_evento.jpg',
        'Página do evento, com todas as fotos para ampliar.',
      ),
    ],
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
