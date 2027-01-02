// Todo o conteúdo do portfólio fica aqui.
// Para mudar textos, links ou projetos, edite só este arquivo.

import 'dart:ui' show PlatformDispatcher;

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

/// Idioma do site: `false` = português, `true` = inglês. Muda pelo botão PT/EN.
final english = ValueNotifier(_startsInEnglish());

/// Idioma inicial: `?lang=en` ou `?lang=pt` no endereço (antes do `#`) vence;
/// sem ele, português só se o navegador estiver em português.
bool _startsInEnglish() {
  final lang = Uri.base.queryParameters['lang'];
  if (lang != null) return lang == 'en';
  return PlatformDispatcher.instance.locale.languageCode != 'pt';
}

/// Texto fixo da interface nos dois idiomas.
String tr(String pt, String en) => english.value ? en : pt;

Profile get profile => english.value ? _profileEn : _profilePt;
List<Experience> get experiences =>
    english.value ? _experiencesEn : _experiencesPt;
List<SkillGroup> get skillGroups =>
    english.value ? _skillGroupsEn : _skillGroupsPt;
List<Education> get education => english.value ? _educationEn : _educationPt;
List<Project> get projects => english.value ? _projectsEn : _projectsPt;

// ---------------------------------------------------------------- Português

// TODO(JMGatsDev): preencher link do currículo (resumeUrl).
const _profilePt = Profile(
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

const _experiencesPt = <Experience>[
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

const _skillGroupsPt = <SkillGroup>[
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

const _educationPt = <Education>[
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

const _projectsPt = <Project>[
  Project(
    title: 'Catálogo de Filmes',
    description:
        'Catálogo do TMDB com busca, filtro por gênero, trailer, onde assistir '
        'no Brasil e favoritos no Firestore, com login Google e tema escuro.',
    tags: ['Flutter', 'GetX', 'Firebase', 'API REST'],
    repoUrl: 'https://github.com/JMGatsDev/Catalogo-de-Filmes',
    icon: Icons.movie,
    highlight: true,
    slug: 'filmes',
    category: 'PROJETO PESSOAL · CATÁLOGO DE FILMES',
    status: 'ATUALIZADO EM 2026',
    about:
        'App para descobrir filmes com os dados do TMDB: destaques, mais '
        'populares e mais bem avaliados, busca em todo o catálogo e filtro por '
        'gênero. Cada filme mostra sinopse, elenco, trailer no YouTube e os '
        'streamings onde está disponível no Brasil. Em 2026 ganhou paginação, '
        'onde assistir, testes com CI e um visual novo em tema escuro.',
    points: [
      'GetX em camadas: cada módulo tem page, controller e binding, e os '
          'controllers usam services e repositories',
      'Firebase Auth com login Google, favoritos no Cloud Firestore e chave '
          'do TMDB fora do código, lida do Remote Config',
      'Testes de login, paginação, busca, detalhes, favoritos e tela pequena '
          'com letra grande, rodando no GitHub Actions a cada PR',
    ],
    cover: [1, 3, 5],
    screens: [
      ProjectScreen(
        'assets/projetos/filmes/1_login.jpg',
        'Abertura com login pelo Google.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/2_home.jpg',
        'Início com filmes em destaque, mais populares e mais bem avaliados, '
            'que carregam mais ao rolar.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/3_busca.jpg',
        'Busca por nome em todo o TMDB, com filtro por gênero.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/4_detalhe.jpg',
        'Detalhe do filme: nota, duração, gêneros, sinopse e trailer.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/5_onde_assistir.jpg',
        'Onde assistir no Brasil, elenco e pôsteres.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/6_favoritos.jpg',
        'Favoritos salvos na nuvem, visíveis só para o próprio usuário.',
      ),
    ],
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
        'Controle de horas por projeto: cronômetro que roda com o app '
        'fechado, valor por hora, prazos, resumo por etiqueta e widget.',
    tags: ['Flutter', 'Modular', 'Bloc', 'Isar', 'Firebase'],
    repoUrl: 'https://github.com/JMGatsDev/timer',
    icon: Icons.timer,
    highlight: true,
    slug: 'timer',
    category: 'PROJETO PESSOAL · CONTROLE DE HORAS',
    status: 'ATUALIZADO EM 2026',
    about:
        'App para controlar as horas gastas em projetos: você define a '
        'estimativa, marca o tempo das tasks e vê quanto foi usado, quanto '
        'falta e quanto foi faturado. Começou na Academia do Flutter e em 2026 '
        'ganhou cronômetro em segundo plano, sessões, lançamento manual, '
        'resumos, lembretes, widget e um visual novo em Material 3.',
    points: [
      'Flutter Modular + Bloc/Cubit, em camadas, com Isar como banco local: '
          'tudo funciona offline',
      'Cronômetro que continua com o app fechado, notificação fixa com botão '
          'Pausar e widget nativo em Kotlin com home_widget',
      'Resumo semanal e mensal por projeto e etiqueta, com exportação em CSV, '
          'e login com Google pelo Firebase Auth',
    ],
    cover: [0, 1, 5],
    screens: [
      ProjectScreen(
        'assets/projetos/timer/1_home.jpg',
        'Home: projetos com cliente, prazo e progresso, e o cronômetro que '
            'está rodando no topo.',
      ),
      ProjectScreen(
        'assets/projetos/timer/2_detalhe.jpg',
        'Detalhe do projeto: horas usadas, restantes e faturadas, gráfico e '
            'tasks com etiquetas.',
      ),
      ProjectScreen(
        'assets/projetos/timer/3_sessoes.jpg',
        'Sessões da task: cada início e parada fica registrado com data e '
            'hora.',
      ),
      ProjectScreen(
        'assets/projetos/timer/4_lancar_tempo.jpg',
        'Lançamento manual de horas, para o tempo que não foi cronometrado.',
      ),
      ProjectScreen(
        'assets/projetos/timer/5_editar_projeto.jpg',
        'Projeto com cliente, estimativa, valor por hora, prazo e cor.',
      ),
      ProjectScreen(
        'assets/projetos/timer/6_resumo.jpg',
        'Resumo do mês: horas por dia, por projeto e por etiqueta.',
      ),
      ProjectScreen(
        'assets/projetos/timer/7_widget.jpg',
        'Widget na tela inicial com o cronômetro em andamento.',
      ),
      ProjectScreen(
        'assets/projetos/timer/8_configuracoes.jpg',
        'Lembrete diário, aviso de prazo e escolha de tema.',
      ),
    ],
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
    title: 'War of Genesis Wiki',
    description:
        'Wiki de fã do jogo War of Genesis: Idle Loot, com dados extraídos do '
        'cache do jogo, builds por classe e level e calculadoras.',
    tags: ['Astro', 'TypeScript', 'Dart', 'GitHub Pages'],
    repoUrl: 'https://github.com/JMGatsDev/war_of_genesis_wiki',
    icon: Icons.menu_book,
    demoUrl: 'https://jmgatsdev.github.io/war_of_genesis_wiki/',
    category: 'PROJETO PESSOAL · WIKI DE JOGO',
    status: 'NO AR · VERSÃO 1.1',
    about:
        'Wiki não oficial, em português, do jogo War of Genesis: Idle Loot. '
        'Reúne personagens, skills, equipamentos, itens, monstros, estágios e '
        'drops, com builds por classe e level e calculadoras de level, farm e '
        'pontos de skill.',
    points: [
      'Um script em Dart lê o cache do jogo (MessagePack) e gera os JSON que '
          'o Astro transforma nas páginas do site',
      'Builds validadas contra os dados do jogo e busca geral com sugestões '
          'e ícones do jogo',
      'Layout para celular (menu lateral, tabelas viram cartões) e deploy no '
          'GitHub Pages por GitHub Actions',
    ],
    cover: [0, 1, 2],
    screens: [
      ProjectScreen(
        'assets/projetos/war_of_genesis/1_inicio.jpg',
        'Início da wiki, com a busca e os atalhos para cada seção.',
      ),
      ProjectScreen(
        'assets/projetos/war_of_genesis/2_build.jpg',
        'Build por classe e level: skills em ordem de prioridade, asa, runa '
            'e pet.',
      ),
      ProjectScreen(
        'assets/projetos/war_of_genesis/3_equipamentos.jpg',
        'Lista de equipamentos com filtros.',
      ),
    ],
  ),
  Project(
    title: 'Vakinha Burger',
    description:
        'Delivery de hambúrgueres: cardápio com busca, sacola editável, pedido '
        'com endereço e forma de pagamento, e histórico em Meus pedidos.',
    tags: ['Flutter', 'Cubit', 'Provider', 'Dio'],
    repoUrl: 'https://github.com/JMGatsDev/vakinha_app',
    icon: Icons.lunch_dining,
    slug: 'vakinha',
    category: 'PROJETO PESSOAL · DELIVERY DE HAMBÚRGUERES',
    status: 'ATUALIZADO EM 2026',
    about:
        'App de delivery de hambúrgueres: o usuário cria a conta, escolhe os '
        'lanches no cardápio, ajusta a sacola e envia o pedido com o endereço '
        'e a forma de pagamento na entrega. Começou na Dart Week e em 2026 '
        'ganhou envio e histórico de pedidos, busca, sessão que se renova '
        'sozinha e um visual novo com painéis de vidro.',
    points: [
      'MVC com Cubit: cada página tem page, controller, state e router, com '
          'as dependências injetadas pelo Provider',
      'Interceptor do Dio que renova o token vencido e repete a requisição, '
          'com os tokens criptografados no aparelho',
      'Testes de login, cardápio, pedidos e renovação do token, inclusive com '
          'requisições simultâneas',
    ],
    cover: [1, 2, 3],
    screens: [
      ProjectScreen(
        'assets/projetos/vakinha/1_login.jpg',
        'Login com e-mail e senha. Quem já entrou vai direto para o cardápio.',
      ),
      ProjectScreen(
        'assets/projetos/vakinha/2_cardapio.jpg',
        'Cardápio com busca, adição direta pelo "+" e o total da sacola.',
      ),
      ProjectScreen(
        'assets/projetos/vakinha/3_detalhe.jpg',
        'Detalhe do lanche, com quantidade e preço calculado na hora.',
      ),
      ProjectScreen(
        'assets/projetos/vakinha/4_sacola.jpg',
        'Sacola com quantidades editáveis, endereço e pagamento na entrega '
            'em dinheiro, cartão ou Pix.',
      ),
    ],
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

// ------------------------------------------------------------------ English

const _profileEn = Profile(
  name: 'João Marcos Gatis',
  role: 'Flutter Mobile Developer',
  headline:
      '5+ years building Flutter apps for Android and iOS, '
      'from architecture to release on Google Play and the App Store.',
  location: 'Salvador, Brazil',
  about:
      "I'm a mobile developer with 5+ years of experience in Flutter and Dart, "
      'working across the full lifecycle of Android and iOS apps. I work with '
      'Clean Architecture, MVVM and BLoC/Cubit, REST API integration, Firebase '
      'and Google Maps, and I have migrated native Android (Java) apps to '
      'Flutter.\n\n'
      'Day to day, I work in agile teams, review code, mentor junior developers '
      'and gather requirements directly with clients, turning business needs '
      'into app features.',
  highlights: [
    Highlight('5+', 'years with Flutter'),
    Highlight('Android + iOS', 'one codebase'),
    Highlight('Play + App Store', 'published apps'),
  ],
  githubUrl: 'https://github.com/JMGatsDev',
  linkedinUrl: 'https://www.linkedin.com/in/joaomarcosgatis/',
  email: 'joaodev2001@gmail.com',
  resumeUrl: null,
);

const _experiencesEn = <Experience>[
  Experience(
    company: 'Solos Brasil',
    role: 'Flutter Mobile Developer',
    period: 'Mar 2021 – Present',
    current: true,
    bullets: [
      'Build and maintain Flutter apps for Android and iOS, from architecture '
          'to store release, for service marketplace and operational data '
          'collection clients.',
      'Contribute to architecture decisions (MVVM + BLoC, Flutter Modular, '
          "Provider) and to defining the team's coding standards.",
      'Review pull requests to ensure Clean Code, SOLID and the agreed '
          'architecture, and support junior developers.',
      'Built geolocation-based service provider search with Google Maps and '
          'REST APIs, the core feature of a marketplace app.',
      'Integrate Firebase (Auth, Cloud Messaging and Storage) for '
          'authentication, push notifications and file uploads.',
      'Internationalize apps with l10n, such as an app available in 3 '
          'languages, preparing them for new markets.',
      'Gather requirements with clients and work in Scrum/Kanban sprints.',
    ],
  ),
  Experience(
    company: 'Horizon – Inovação e Tecnologia',
    role: 'Flutter/Android Mobile Developer (Freelance)',
    period: 'Oct 2024 – Mar 2025',
    bullets: [
      'Migrated native Android (Java) apps to Flutter, unifying Android and '
          'iOS into a single codebase.',
      'Maintained the legacy Java app ACE in production, fixing critical bugs '
          'and improving stability.',
    ],
  ),
];

const _skillGroupsEn = <SkillGroup>[
  SkillGroup('Mobile', Icons.smartphone, [
    'Flutter',
    'Dart',
    'Native Android (Java)',
    'iOS (via Flutter)',
  ]),
  SkillGroup('Architecture', Icons.account_tree_outlined, [
    'Clean Architecture',
    'MVVM',
    'MVC',
    'SOLID',
    'Clean Code',
  ]),
  SkillGroup('State management', Icons.sync_alt, [
    'BLoC/Cubit',
    'Provider',
    'Flutter Modular',
    'GetX',
    'Riverpod',
  ]),
  SkillGroup('Integrations', Icons.hub_outlined, [
    'REST APIs',
    'Google Maps API',
    'Firebase Auth',
    'Cloud Messaging',
    'Firebase Storage',
    'Internationalization (l10n)',
  ]),
  SkillGroup('Tools and processes', Icons.build_outlined, [
    'Git',
    'GitLab',
    'Code review',
    'Scrum',
    'Kanban',
    'Google Play and App Store',
  ]),
  SkillGroup('Languages', Icons.translate, [
    'Portuguese (native)',
    'English (intermediate)',
  ]),
];

const _educationEn = <Education>[
  Education(
    title: "Bachelor's in Software Engineering",
    institution: 'UCSal – Catholic University of Salvador',
    period: '2019 – 2025',
    icon: Icons.school_outlined,
  ),
  Education(
    title: 'Academia do Flutter',
    institution: 'Course',
    period: '2024',
    icon: Icons.workspace_premium_outlined,
  ),
  Education(
    title: 'Building Android/iOS/Web Apps with Flutter',
    institution: 'Udemy',
    period: '2021',
    icon: Icons.workspace_premium_outlined,
  ),
];

const _projectsEn = <Project>[
  Project(
    title: 'Movie Catalog',
    description:
        'TMDB catalog with search, genre filter, trailers, where to watch in '
        'Brazil and favorites in Firestore, with Google sign-in and a dark theme.',
    tags: ['Flutter', 'GetX', 'Firebase', 'REST API'],
    repoUrl: 'https://github.com/JMGatsDev/Catalogo-de-Filmes',
    icon: Icons.movie,
    highlight: true,
    slug: 'filmes',
    category: 'PERSONAL PROJECT · MOVIE CATALOG',
    status: 'UPDATED IN 2026',
    about:
        'An app to discover movies with TMDB data: featured, most popular and '
        'top-rated titles, search across the whole catalog and a genre filter. '
        'Each movie shows its synopsis, cast, YouTube trailer and the streaming '
        'services where it is available in Brazil. In 2026 it gained '
        'pagination, where to watch, tests with CI and a new dark look.',
    points: [
      'GetX in layers: each module has a page, controller and binding, and '
          'controllers use services and repositories',
      'Firebase Auth with Google sign-in, favorites in Cloud Firestore and the '
          'TMDB key kept out of the code, read from Remote Config',
      'Tests for login, pagination, search, details, favorites and small '
          'screens with large text, running on GitHub Actions on every PR',
    ],
    cover: [1, 3, 5],
    screens: [
      ProjectScreen(
        'assets/projetos/filmes/1_login.jpg',
        'Opening screen with Google sign-in.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/2_home.jpg',
        'Home with featured, most popular and top-rated movies, loading more '
            'as you scroll.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/3_busca.jpg',
        'Search by title across all of TMDB, with a genre filter.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/4_detalhe.jpg',
        'Movie details: rating, runtime, genres, synopsis and trailer.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/5_onde_assistir.jpg',
        'Where to watch in Brazil, cast and posters.',
      ),
      ProjectScreen(
        'assets/projetos/filmes/6_favoritos.jpg',
        'Favorites saved in the cloud, visible only to their owner.',
      ),
    ],
  ),
  Project(
    title: 'DW Barbershop',
    description:
        'Barbershop management: add, search and edit staff, a schedule for '
        'each barber and client booking, with admin and staff roles.',
    tags: ['Flutter', 'Riverpod', 'MVVM', 'Dio'],
    repoUrl: 'https://github.com/JMGatsDev/dw_barbershop',
    icon: Icons.content_cut,
    highlight: true,
    slug: 'barbershop',
    category: 'PERSONAL PROJECT · BARBERSHOP MANAGEMENT',
    status: 'UPDATED IN 2026',
    about:
        'An app for barbershop owners to organize their team and schedule: '
        'they register the shop and its staff, each barber has their own '
        'schedule and clients are booked into free slots. It started at Dart '
        'Week and was updated to Flutter 3.47 and Riverpod 3, gaining search, '
        'editing, deletion and a new look.',
    points: [
      'MVVM with Riverpod 3 and code generation: each screen has a screen, '
          'view model and state',
      'Errors handled with a custom Either, and the access token injected '
          'into requests by a Dio interceptor',
      'Two access roles (admin and staff), a calendar schedule with '
          'Syncfusion and a local API that starts along with the app',
    ],
    cover: [2, 4, 5],
    screens: [
      ProjectScreen(
        'assets/projetos/barbershop/1_login.jpg',
        'Email and password login, for admins or staff.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/2_criar_conta.jpg',
        'Admin sign-up. Next, they register the barbershop with its opening '
            'days and hours.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/3_home_adm.jpg',
        'Admin home: staff list with search, editing and deletion, plus '
            "shortcuts to book a client or see each barber's schedule.",
      ),
      ProjectScreen(
        'assets/projetos/barbershop/4_editar_colaborador.jpg',
        'Editing a staff member: details, working days and hours.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/5_agendar_cliente.jpg',
        'Booking: client name, a date on the calendar and one of the staff '
            "member's free slots.",
      ),
      ProjectScreen(
        'assets/projetos/barbershop/6_agenda.jpg',
        "Staff member's schedule in calendar view.",
      ),
      ProjectScreen(
        'assets/projetos/barbershop/7_detalhe_agendamento.jpg',
        'Tapping a slot in the schedule shows the client, date and time.',
      ),
      ProjectScreen(
        'assets/projetos/barbershop/8_home_colaborador.jpg',
        'Staff home: how many clients they have today, and shortcuts to book '
            'and see their own schedule.',
      ),
    ],
  ),
  Project(
    title: 'Job Timer',
    description:
        'Time tracking per project: a stopwatch that keeps running with the '
        'app closed, hourly rate, deadlines, summaries by tag and a widget.',
    tags: ['Flutter', 'Modular', 'Bloc', 'Isar', 'Firebase'],
    repoUrl: 'https://github.com/JMGatsDev/timer',
    icon: Icons.timer,
    highlight: true,
    slug: 'timer',
    category: 'PERSONAL PROJECT · TIME TRACKING',
    status: 'UPDATED IN 2026',
    about:
        'An app to track the hours spent on projects: you set the estimate, '
        'time your tasks and see how much was used, how much is left and how '
        'much was billed. It started at Academia do Flutter and in 2026 gained '
        'a background stopwatch, sessions, manual entries, summaries, '
        'reminders, a widget and a new Material 3 look.',
    points: [
      'Flutter Modular + Bloc/Cubit in layers, with Isar as the local '
          'database: everything works offline',
      'A stopwatch that keeps running with the app closed, a persistent '
          'notification with a Pause button and a native Kotlin widget with '
          'home_widget',
      'Weekly and monthly summaries by project and tag with CSV export, and '
          'Google sign-in with Firebase Auth',
    ],
    cover: [0, 1, 5],
    screens: [
      ProjectScreen(
        'assets/projetos/timer/1_home.jpg',
        'Home: projects with client, deadline and progress, and the running '
            'stopwatch at the top.',
      ),
      ProjectScreen(
        'assets/projetos/timer/2_detalhe.jpg',
        'Project details: hours used, left and billed, a chart and tasks with '
            'tags.',
      ),
      ProjectScreen(
        'assets/projetos/timer/3_sessoes.jpg',
        'Task sessions: every start and stop is logged with date and time.',
      ),
      ProjectScreen(
        'assets/projetos/timer/4_lancar_tempo.jpg',
        'Manual time entry, for time that was not tracked live.',
      ),
      ProjectScreen(
        'assets/projetos/timer/5_editar_projeto.jpg',
        'A project with client, estimate, hourly rate, deadline and color.',
      ),
      ProjectScreen(
        'assets/projetos/timer/6_resumo.jpg',
        'Monthly summary: hours per day, per project and per tag.',
      ),
      ProjectScreen(
        'assets/projetos/timer/7_widget.jpg',
        'Home screen widget with the running stopwatch.',
      ),
      ProjectScreen(
        'assets/projetos/timer/8_configuracoes.jpg',
        'Daily reminder, deadline alerts and theme choice.',
      ),
    ],
  ),
  Project(
    title: 'Nordeste Jiu-Jitsu',
    description:
        "Website for Sensei Marcos Alemão's team, where I'm a contributor: "
        'contact, class schedule and event gallery, with automatic deploys.',
    tags: ['Astro', 'TypeScript', 'GitHub Actions', 'GitHub Pages'],
    icon: Icons.sports_martial_arts,
    demoUrl: 'https://senseimarcosalemaonordestejiujitsu.github.io/',
    category: 'COLLABORATION · JIU-JITSU TEAM WEBSITE',
    status: 'LIVE',
    about:
        'Website for the MMA Nordeste Jiu-Jitsu team, led by Sensei Marcos '
        "Alemão in Salvador, where I'm a contributor. It brings together the "
        "team's introduction, classes, contact info and a gallery with photos "
        "from the team's events.",
    points: [
      'Built with Astro, deployed to GitHub Pages by GitHub Actions on every '
          'push to main',
      'Each event is a folder of photos: its name (YYYY-MM-...) sets the date '
          'and order, with no code changes needed',
      'WhatsApp, Instagram, address and schedule live in a JSON file editable '
          'right on GitHub, and a script shrinks the photos before upload',
    ],
    cover: [0, 1, 2],
    screens: [
      ProjectScreen(
        'assets/projetos/sensei/1_inicio.jpg',
        'Home: team introduction and shortcuts to the trial class and the '
            'schedule.',
      ),
      ProjectScreen(
        'assets/projetos/sensei/2_eventos.jpg',
        'Event gallery, built from the photo folders.',
      ),
      ProjectScreen(
        'assets/projetos/sensei/3_evento.jpg',
        'Event page, with every photo ready to enlarge.',
      ),
    ],
  ),
  Project(
    title: 'War of Genesis Wiki',
    description:
        'Fan wiki for the game War of Genesis: Idle Loot, with data extracted '
        "from the game's cache, builds by class and level, and calculators.",
    tags: ['Astro', 'TypeScript', 'Dart', 'GitHub Pages'],
    repoUrl: 'https://github.com/JMGatsDev/war_of_genesis_wiki',
    icon: Icons.menu_book,
    demoUrl: 'https://jmgatsdev.github.io/war_of_genesis_wiki/',
    category: 'PERSONAL PROJECT · GAME WIKI',
    status: 'LIVE · VERSION 1.1',
    about:
        'An unofficial, Portuguese-language wiki for the game War of Genesis: '
        'Idle Loot. It covers characters, skills, equipment, items, monsters, '
        'stages and drops, with builds by class and level and level, farming '
        'and skill point calculators.',
    points: [
      "A Dart script reads the game's cache (MessagePack) and generates the "
          'JSON files that Astro turns into the site pages',
      'Builds validated against the game data, and a global search with '
          'suggestions and in-game icons',
      'Mobile layout (side menu, tables become cards) and deploys to GitHub '
          'Pages via GitHub Actions',
    ],
    cover: [0, 1, 2],
    screens: [
      ProjectScreen(
        'assets/projetos/war_of_genesis/1_inicio.jpg',
        'Wiki home, with search and shortcuts to each section.',
      ),
      ProjectScreen(
        'assets/projetos/war_of_genesis/2_build.jpg',
        'Build by class and level: skills in priority order, wings, rune '
            'and pet.',
      ),
      ProjectScreen(
        'assets/projetos/war_of_genesis/3_equipamentos.jpg',
        'Equipment list with filters.',
      ),
    ],
  ),
  Project(
    title: 'Vakinha Burger',
    description:
        'Burger delivery: menu with search, editable bag, orders with address '
        'and payment method, and an order history.',
    tags: ['Flutter', 'Cubit', 'Provider', 'Dio'],
    repoUrl: 'https://github.com/JMGatsDev/vakinha_app',
    icon: Icons.lunch_dining,
    slug: 'vakinha',
    category: 'PERSONAL PROJECT · BURGER DELIVERY',
    status: 'UPDATED IN 2026',
    about:
        'A burger delivery app: users create an account, pick items from the '
        'menu, adjust the bag and place the order with an address and a '
        'pay-on-delivery method. It started at Dart Week and in 2026 gained '
        'order placement and history, search, a session that renews itself '
        'and a new look with glass panels.',
    points: [
      'MVC with Cubit: each page has a page, controller, state and router, '
          'with dependencies injected by Provider',
      'Dio interceptor that renews an expired token and retries the request, '
          'with tokens encrypted on the device',
      'Tests for login, menu, orders and token renewal, including '
          'simultaneous requests',
    ],
    cover: [1, 2, 3],
    screens: [
      ProjectScreen(
        'assets/projetos/vakinha/1_login.jpg',
        'Email and password login. Signed-in users go straight to the menu.',
      ),
      ProjectScreen(
        'assets/projetos/vakinha/2_cardapio.jpg',
        'Menu with search, quick add with "+" and the bag total.',
      ),
      ProjectScreen(
        'assets/projetos/vakinha/3_detalhe.jpg',
        'Item details, with quantity and the price updated instantly.',
      ),
      ProjectScreen(
        'assets/projetos/vakinha/4_sacola.jpg',
        'Bag with editable quantities, address and payment on delivery by '
            'cash, card or Pix.',
      ),
    ],
  ),
  Project(
    title: 'Delivery (Android)',
    description:
        'Native Android app in Java, in progress. User sign-up with Firebase '
        'Auth is done; login, menu and orders are next.',
    tags: ['Java', 'Android', 'Firebase Auth'],
    repoUrl: 'https://github.com/JMGatsDev/delivery',
    icon: Icons.delivery_dining,
  ),
];
