# FutLike

App mobile para atletas de base, desenvolvido em Flutter para Android e iOS.

> **Status: implementação da direção escura.** O cliente aprovou a direção escura (neon) do [Figma](https://www.figma.com/design/Os6Db7GtGM3Uao90GokVPV/FutLike---App-Android--Design-oficial-?node-id=0-1) (seção "Direção do cliente (escura, neon)"). O código já tem a fundação (tokens, fontes, tema escuro, ícones, logo e marca); as telas entram pelas tarefas do Scrum Board no Notion.

## Requisitos

- Flutter 3.41.7 / Dart 3.11.5, fixados no `.fvmrc`
- [FVM](https://fvm.app/): instalação em [docs/development.md](docs/development.md)

## Rodando o projeto

```
fvm install
fvm flutter pub get
fvm flutter run
```

Use sempre `fvm flutter`, nunca `flutter` direto.

## Qualidade

```
fvm dart format .
fvm flutter analyze
fvm flutter test
```

Os três precisam passar antes de abrir um PR. O `analyze` precisa terminar sem nenhum aviso.

## Stack

- Arquitetura MVVM: Screen → ViewModel → Repository → Service
- Estado e injeção de dependências: `flutter_riverpod`
- Navegação: `go_router`
- Ícones: SVGs do Figma com `flutter_svg`
- Fontes embutidas: Big Shoulders Display, Archivo e Barlow Condensed

## Workflow

1. Pegue uma task
2. Crie uma branch a partir da `main`
3. Desenvolva
4. Rode format, analyze e test
5. Abra o PR e solicite review
6. Merge após aprovação e CI

## Branches

prefixo: `feature/`, `fix/` ou `chore/` + descrição em kebab-case (ex.: `feature/tela-perfil`)

## Commits

`tipo(escopo): descrição`, em português (ex.: `feature(perfil): adiciona tela do atleta`). Tipos e exemplos em [docs/development.md](docs/development.md#commits).

## Documentação

- [Arquitetura](docs/architecture.md)
- [Guia de desenvolvimento](docs/development.md)
- [Decisões](docs/decisions.md)
- [Regras para agentes de IA](AGENTS.md)
