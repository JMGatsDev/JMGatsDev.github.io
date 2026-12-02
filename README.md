# Portfólio João Marcos Gatis

Meu portfólio pessoal, feito com **Flutter Web** e publicado no GitHub Pages:
**https://jmgatsdev.github.io**

## O que tem no site
- Apresentação, experiência, projetos, habilidades, formação e contato numa página só, com tema claro e escuro.
- Projetos com prints ganham um card largo com celulares e uma **página própria**
  (ex.: [DW Barbershop](https://jmgatsdev.github.io/#/projeto/barbershop)), com destaques técnicos e todas as telas descritas.
- Os outros projetos aparecem em cards menores, com link para o código.

## Editar o conteúdo
Textos, links e projetos ficam todos em [`lib/data/portfolio_data.dart`](lib/data/portfolio_data.dart).

Para dar página própria a um projeto, preencha `slug`, `screens` (prints e descrições) e, se quiser,
`category`, `status`, `about`, `points` e `cover`. Os prints ficam em `assets/projetos/<app>/`
(JPEG 540×1200, cerca de 50 KB cada) e a pasta precisa estar declarada no `pubspec.yaml`.

## Rodar localmente
```bash
flutter pub get
flutter run -d chrome
```

## Publicar
Cada `git push` na branch `main` gera o build e publica o site automaticamente
pelo GitHub Actions ([`.github/workflows/deploy.yml`](.github/workflows/deploy.yml)).
