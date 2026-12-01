# Portfólio João Marcos Gatis

Meu portfólio pessoal, feito com **Flutter Web** e publicado no GitHub Pages:
**https://jmgatsdev.github.io**

## Editar o conteúdo
Textos, links e projetos ficam todos em [`lib/data/portfolio_data.dart`](lib/data/portfolio_data.dart).

## Rodar localmente
```bash
flutter pub get
flutter run -d chrome
```

## Publicar
Cada `git push` na branch `main` gera o build e publica o site automaticamente
pelo GitHub Actions ([`.github/workflows/deploy.yml`](.github/workflows/deploy.yml)).
