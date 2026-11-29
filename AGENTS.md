# AGENTS.md — FutLike

Instruções para agentes de IA (Claude Code, Copilot, Cursor, Codex etc.) que trabalham neste repositório. Valem também para pessoas: são as mesmas regras do time.

## O projeto

App mobile FutLike, desenvolvido em Flutter/Dart para cliente.

- Flutter **3.41.7** / Dart 3.11.5, fixados pelo FVM em `.fvmrc`. Não use nem sugira outra versão sem registrar o motivo em `docs/decisions.md`.
- Pacote Dart: `futlike`. Plataformas: Android e iOS. Org/bundle ID: `com.futlike` (provisório, ver `docs/decisions.md`).
- Estado e injeção de dependências: Riverpod (`flutter_riverpod`).
- Navegação: `go_router`.
- Fontes: **Big Shoulders Display** (títulos e números), **Archivo** (rótulos, corpo e a marca em Black Italic) e **Barlow Condensed** Black Italic (celebração), embutidas em `assets/fonts/` (sem `google_fonts`; ver `docs/decisions.md`).
- Ícones: SVGs exportados do Figma em `assets/icons/`, desenhados com `flutter_svg` pelo widget `FutLikeIcon`.
- **Fase atual: implementação da direção escura.** O cliente escolheu a direção visual escura (neon). A fundação já está no código (tokens, fontes, tema escuro, ícones, logo e marca); as telas e os componentes entram tarefa por tarefa. Não implemente telas ou componentes sem uma tarefa que peça.
- Tarefas: Scrum Board do projeto no Notion (página "Futlike" → Tasks). Cada tarefa diz quais telas do Figma implementar (nome e node-id), a pasta, a rota e o que testar.
- Design: arquivo "FutLike - App Android (Design oficial)" do Figma: https://www.figma.com/design/Os6Db7GtGM3Uao90GokVPV/FutLike---App-Android--Design-oficial-?node-id=0-1 Na página "Telas", **a seção "Direção do cliente (escura, neon)" (node `149:717`) é a referência a implementar**: telas E1–E12 e D01–D20, os componentes escuros e as anotações de comportamento. As demais seções da página são a primeira direção (clara) e só servem de referência para fluxos que ainda não têm versão escura (Responsável, Perfil público). A página "Fundamentos" tem o ícone do app. O Figma é a única referência de design. **O Figma é somente leitura:** nunca crie, edite, mova ou apague nada no arquivo (nós, estilos, variáveis, componentes, comentários), nem mesmo se a tarefa pedir. Use apenas ferramentas de leitura (contexto de design, metadados, screenshots, variáveis). Se o design parecer errado ou incompleto, avise na resposta para a pessoa resolver com o design.

Enquanto um item estiver "a definir", não escolha por conta própria: pergunte.

## Antes de começar

Leia, nesta ordem de prioridade:

1. `docs/architecture.md`: camadas, responsabilidades e estrutura de pastas. **Prevalece sobre qualquer outra convenção**, inclusive as suas.
2. `docs/decisions.md`: decisões já tomadas e o motivo de cada uma. Não reverta uma decisão registrada ali sem pedir.
3. `docs/development.md`: setup, comandos, onde fica cada coisa e como adicionar uma tela.

## Comandos

A versão do Flutter vem do FVM (`.fvmrc`), então todo comando passa pelo `fvm`. Rodar `flutter` direto usa o Flutter instalado na máquina, que pode ser outra versão e quebrar a compilação.

```
fvm flutter pub get
fvm flutter run
fvm dart format .
fvm flutter analyze
fvm flutter test
```

Se o `fvm` não estiver instalado, não rode os comandos com outro Flutter: avise a pessoa e aponte o setup em `docs/development.md`.

O CI roda `dart format --set-exit-if-changed`, `flutter analyze` e `flutter test`. **Antes de dar uma tarefa como concluída, rode os três e confirme que passam.** O `flutter analyze` precisa terminar sem nenhum aviso.

## Arquitetura (MVVM + Riverpod)

```
Screen → ViewModel → Repository → Service → API / Firebase / SDK
```

- A **Screen** só monta a interface e repassa ações para o ViewModel. Nunca acessa Repository, Service ou API diretamente.
- O **ViewModel** controla o estado da tela e chama Repositories.
- O **Repository** sabe *o que* fazer com os dados; o **Service** sabe *como* falar com a fonte.
- Os **Models** representam dados e não dependem da interface.
- Não crie camadas, classes ou abstrações sem uma responsabilidade real que as justifique.

Detalhes em `docs/architecture.md`.

### Onde colocar cada arquivo

| Se o código... | Vai em |
| --- | --- |
| É uma tela completa | `lib/ui/<feature>/screens/` |
| Controla o estado de uma feature | `lib/ui/<feature>/view_models/` |
| É um widget usado só por uma feature | `lib/ui/<feature>/widgets/` |
| É um widget usado por mais de uma feature | `lib/ui/core/shared/widgets/` |
| Define cor, fonte, espaçamento ou tema | `lib/ui/core/shared/themes/` |
| Representa dados | `lib/data/models/` |
| Abstrai o acesso a dados | `lib/data/repositories/` |
| Fala com API, Firebase ou SDK | `lib/data/services/` |
| Define rotas | `lib/routing/` |
| Configuração global | `lib/config/` |
| Auxiliar genérico de verdade | `lib/utils/` |

Um widget só vai para `shared/` quando já é reutilizado de fato, não "porque talvez seja".

## Interface

### Tokens de design

Use sempre os tokens de `lib/ui/core/shared/themes/`:

Direção escura (a que está em uso):

- `FutLikeDarkColors` (cores; os nomes espelham as variáveis `escuro/*` do Figma: `escuro/texto-suave` → `textoSuave`, `escuro/sobre-neon` → `sobreNeon`; também os degradês `gradienteNeon`, `gradienteMetalico` e `haloNeon`);
- `FutLikeDarkFonts` (estilos de texto das telas escuras, nomeados pelo uso: `tituloCartao`, `botao`, `rotuloForte`, `marca`, `tituloCelebracao` etc.; a direção escura não tem estilos de texto no Figma);
- `FutLikeSpaces` (espaçamentos: `s4`, `s8`, `s12`, `s16`, `s24`..., `margemTela`, `alvoToque`) e `FutLikeRadii` (arredondamentos: `campo`, `cartao`, `folha`, `pilula`...);
- `FutLikeTheme.escuro()` (o `ThemeData` do app; já configura campo de texto, folha inferior, snackbar e divisor).

Primeira direção (clara), mantida como referência: `FutLikeColors`, `FutLikeFonts` (as famílias `familiaTitulo` e `familiaCorpo` valem para as duas direções), `FutLikeClubTheme` e `FutLikeTheme.light(clube)`.

Importe tudo de uma vez com `lib/ui/core/shared/themes/themes.dart`.

Tamanhos e sombras ainda não têm tokens: entram com a primeira tela que precisar, a partir dos valores do Figma, em `themes/`.

**Nunca** use valores soltos como `Color(0xFF...)`, `Colors.blue`, `fontSize: 14` ou `EdgeInsets.all(13)` dentro de telas e widgets. Se o Figma usa um valor que ainda não existe nos tokens, adicione-o no arquivo de tema certo e avise na resposta.

Os estilos de texto não têm cor; aplique com `copyWith`:

```dart
Text('ATRIBUTOS', style: FutLikeDarkFonts.tituloCartao.copyWith(color: FutLikeDarkColors.texto))
```

As tabelas de cores e estilos estão em `docs/decisions.md`.

### Tema por clube

Na direção escura, **o app não muda de cor por clube**: a cor de ação é sempre o neon. O clube aparece só no escudo e no nome (carta, cabeçalho do perfil, Meus clubes). Se o escudo de cada clube vai ter cor própria ainda está **a definir** (ver pendentes em `docs/decisions.md`): pergunte antes de decidir. `FutLikeClubTheme` e o `temaDoClubeProvider` continuam no código, mas são da direção clara; não os use nas telas escuras.

### Ícones

Os SVGs ficam em `assets/icons/`, são exportados do Figma e têm uma cor só (a cor é aplicada no código). Desenhe-os com `FutLikeIcon(FutLikeIcone.perfil, cor: ...)`. Não use `Icons.*` do Material em telas do app.

Se a tela precisa de um ícone que ainda não existe: exporte o SVG do Figma (com `get_design_context`, baixando o asset), tire do `<svg>` os atributos `preserveAspectRatio`, `overflow` e `style`, salve em `assets/icons/<nome>.svg`, adicione o valor no enum `FutLikeIcone` e avise na resposta. Antes, confira se o desenho já existe com outro tamanho ou cor: os ícones do Figma seguem os Material Icons e muitos se repetem (ex.: o "+" do botão Registrar é o `adicionar`). Ilustrações e fotos (recortes de treino, artes da carta, fundo do estádio) vão em `assets/images/`.

### Widgets compartilhados

**Antes de criar qualquer widget, confira os que já existem** em `lib/ui/core/shared/widgets/`. Se um deles resolve, use-o, mesmo que precise de um parâmetro novo, em vez de criar outro parecido.

| Widget | Uso |
| --- | --- |
| `FutLikeIcon` (+ enum `FutLikeIcone`) | Todo ícone do app, numa cor só. |
| `LogoFutLike` | Símbolo do FutLike (F com a tabela), componente "Logo FutLike (escuro)". |
| `MarcaFutLike` | Palavra "FUTLIKE" com a tagline "GESTÃO ESPORTIVA"; `escala` para outros tamanhos, `comTagline: false` na barra superior. |
| `BotaoPrimario` | Botão principal em pílula com degradê neon; `icone`, `carregando` e `estiloRotulo` opcionais. Sem `onPressed` fica desabilitado. |
| `BotaoTexto` | Botão só de texto com alvo de 48 dp ("Desfazer escolhas", "Excluir"). |
| `CartaoSuperficie` | Cartão `escuro/superficie` com borda; `padding` e `raio` ajustáveis. |
| `ChipOpcao` | Chip de filtro (selecionado em neon), com ícone opcional antes ou depois do rótulo. |
| `BarraSuperiorAcao` | Barra das telas fora das abas: botão voltar/fechar de 48 dp e título em duas cores. |
| `TituloDuasCores` | Título com a última parte em neon; `TituloDuasCores.ultimaPalavra` divide o texto sozinho. |

Quando nenhum servir, **prefira criar o widget local**, em `lib/ui/<feature>/widgets/`. Ele só vai para `shared/` quando já for usado por mais de uma feature. Os componentes que o Figma já mostra em várias features (botões, campo, cartão, barra de navegação, carta do atleta) têm tarefas próprias e entram direto em `shared/`. Todo widget que entrar em `shared/` ganha uma linha nesta tabela e um export em `lib/ui/core/shared/widgets/widgets.dart`.

## Navegação

- Os caminhos ficam em `Routes` (`lib/routing/routes.dart`). Navegue sempre com as constantes (`context.go(Routes.inicio)`), nunca com o texto do caminho.
- As rotas são registradas em `lib/routing/router.dart`. O topo do arquivo tem o passo a passo para adicionar uma tela.
- A raiz (`/`) redireciona para as boas-vindas. As rotas já registradas e as planejadas estão em `docs/development.md`.
- As quatro abas (Perfil, Meu Dia, Galeria, Buscar) ficam num `StatefulShellRoute` com a barra de navegação escura; o botão central Registrar (+) não é rota: abre a folha inferior de registro.
- Todo caminho novo em `Routes` entra na lista de `test/routing/router_test.dart`.

## Testes

### Princípio

Um teste só existe se ele **falha quando o comportamento quebra**. Para cada teste que você criar, escreva na resposta, em uma frase, **que bug ele pega**. Se não conseguir dizer, não crie o teste.

### O que testar

Obrigatório:

- **ViewModels:** mudanças de estado (carregando, dados, erro) e ações, com Repositories falsos via `overrides` do `ProviderScope`.
- **Correção de bug:** um teste que reproduz o bug. Ele deve falhar antes da correção e passar depois.

Bem-vindo, mas não obrigatório por enquanto:

- **Repositories:** conversão de dados e regras, com Service falso.
- **`lib/utils/`:** funções puras, com vários casos de entrada e saída.
- **Widgets compartilhados:** o que o widget promete (estados, callbacks, não estourar em tela estreita).

### O que não testar

- Constantes de tema.
- Telas que só exibem texto, sem lógica. O layout ainda muda a cada rodada do Figma.
- Comportamento do Flutter ou de pacotes (o `Text` renderiza, o `go_router` navega).
- Models sem lógica e métodos privados.
- Golden tests (comparação de imagem).

### Regras

1. Testes são escritos **no mesmo PR** do código que testam.
2. **Fakes escritos à mão** em `testing/fakes/`, um por Repository ou Service, reutilizados por todos os testes. Não adicione `mockito` nem `mocktail`.
3. A pasta `test/` espelha a `lib/` (ex.: `test/ui/home/view_models/home_view_model_test.dart`).
4. Nomes de teste em português, descrevendo o comportamento: `'mostra erro quando o repositório falha'`.
5. Um comportamento por teste. Sem `sleep`, sem rede, sem depender da ordem dos testes.
6. Não gere testes em lote. Poucos testes que pegam bugs valem mais que muitos que só repetem o código.
7. **Nunca** altere ou apague um teste existente só para fazê-lo passar. Se um teste quebrou, descubra se o bug está no código ou no teste e explique.
8. Antes de entregar, quebre de propósito o comportamento testado e confirme que o teste falha.

## Código

- **Comentários em português**, descrevendo o que o código faz e por quê. Comentários não conversam com o leitor nem registram recados ("Atenção...", "TODO: fulano ver isso"). Observações para quem pediu a tarefa vão na resposta, não no código.
- Nomes de arquivo em `snake_case.dart`.
- Prefira `const` sempre que possível (o lint cobra).
- Sem `print`; o lint `avoid_print` está ativo.

### Auxiliares (`lib/utils/`)

**Antes de escrever uma função auxiliar** (formatar data, placar, plural, validar texto...), **confira o que já existe em `lib/utils/`**. Se algo lá resolve, use-o, mesmo que precise de um parâmetro novo.

- Regras que dependem da data atual (horário de partida, "hoje", "esta semana") leem a hora por um provider de relógio em `lib/utils/` (ex.: `agoraProvider`), e não por `DateTime.now()`. Assim os testes fixam o "hoje".
- Um auxiliar usado só por uma feature fica nela. Ele vai para `lib/utils/` quando já for usado por mais de uma feature e não depender de nenhuma delas.

## Arquivos de trabalho da IA

**Não crie arquivos Markdown (ou de texto) para registrar o próprio trabalho**: plano, estado, progresso, resumo, notas, checklist, changelog (`PLAN.md`, `STATE.md`, `PROGRESS.md`, `NOTES.md`, `TODO.md`, `SUMMARY.md`, `docs/specs/`, `docs/plans/` e parecidos).

- Plano, progresso e resumo vão **na conversa** com a pessoa e, no fim, na **descrição do PR**.
- Se a sua ferramenta precisa guardar estado, use a pasta temporária dela, fora do repositório. Nada disso entra em commit.
- A documentação do projeto são só os arquivos que já existem (`README.md`, `AGENTS.md`, `CLAUDE.md` e `docs/`). Atualize-os quando a tarefa mudar algo que eles descrevem; um arquivo de documentação novo só com pedido da pessoa.

## O que nunca fazer

- Alterar o Figma de qualquer forma (ver "O projeto").
- Commitar chaves de API, segredos ou arquivos de credenciais (`google-services.json` com dados reais, `.env`, keystores).

## O que não fazer sem pedir antes

- Adicionar, remover ou atualizar dependências no `pubspec.yaml`.
- Mudar a versão do Flutter (do projeto ou do CI).
- Alterar `applicationId`, bundle ID ou arquivos nativos em `android/`, `ios/`, `linux/`, `macos/`, `windows/` e `web/`.
- Alterar o CI (`.github/workflows/`) ou o template de PR.
- Reverter algo registrado em `docs/decisions.md`.
- Mudanças fora do escopo da tarefa (refatorar, renomear, "melhorar" código que não foi pedido). Sugira na resposta e deixe a pessoa decidir.

## Git e PRs

- Branch base: `main`. Branches de trabalho: `feature/`, `fix/` ou `chore/` + descrição curta (ex.: `feature/tela-partidas`).
- Commits no formato `tipo(escopo): descrição`, em português e no presente (ex.: `feat(partidas): adiciona tela de detalhe`). Tipos: `feat`, `fix`, `refactor`, `test`, `docs`, `ci`, `chore`. Detalhes em `docs/development.md`.
- Todo PR segue `.github/PULL_REQUEST_TEMPLATE.md` e precisa do CI verde (`.github/workflows/ci.yml`).
- Não faça commit, push ou abra PR sem a pessoa pedir.
