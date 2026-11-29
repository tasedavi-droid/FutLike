# Desenvolvimento — FutLike

## Setup

1. Instale o [FVM](https://fvm.app/documentation/getting-started/installation).
2. Na raiz do projeto, instale a versão definida em `.fvmrc`:
   ```
   fvm install
   ```
3. Baixe as dependências:
   ```
   fvm flutter pub get
   ```
4. Configure a IDE para usar o SDK em `.fvm/flutter_sdk` (VS Code: `"dart.flutterSdkPath": ".fvm/flutter_sdk"` em `.vscode/settings.json`).

Nunca rode `flutter` direto: use sempre `fvm flutter`.

## Comandos

```
fvm flutter run          # roda o app
fvm dart format .        # formata o código
fvm flutter analyze      # análise estática (precisa terminar sem avisos)
fvm flutter test         # testes
```

Antes de abrir um PR, rode `format`, `analyze` e `test` e confirme que passam; o CI (`.github/workflows/ci.yml`) roda os mesmos três em todo PR e push na `main`, com a versão do Flutter lida do `.fvmrc`.

## Onde fica cada coisa

| O quê | Onde |
| --- | --- |
| Telas | `lib/ui/<feature>/screens/` |
| ViewModels | `lib/ui/<feature>/view_models/` |
| Widgets de uma feature | `lib/ui/<feature>/widgets/` |
| Widgets compartilhados | `lib/ui/core/shared/widgets/` |
| Tokens de design e tema | `lib/ui/core/shared/themes/` |
| Models | `lib/data/models/` |
| Repositories | `lib/data/repositories/` |
| Services | `lib/data/services/` |
| Rotas | `lib/routing/` |
| Configuração global | `lib/config/` |
| Auxiliares | `lib/utils/` |
| Fakes de teste | `testing/fakes/` |
| Imagens (logo) | `assets/images/` |
| Ícones (SVG do Figma) | `assets/icons/` |
| Fontes e licenças | `assets/fonts/` |

## Como adicionar uma tela

1. Crie a pasta da feature, se não existir: `lib/ui/<feature>/` com `screens/`, `view_models/` e `widgets/`.
2. Se a tela precisa de dados, crie (ou reutilize) Model, Service e Repository em `lib/data/`, cada um com seu provider.
3. Crie o ViewModel em `view_models/`, expondo o estado da tela e as ações.
4. Crie a Screen em `screens/`, lendo o ViewModel pelo Riverpod e usando só tokens de `themes/` e widgets de `shared/widgets/`.
5. Adicione o caminho em `lib/routing/routes.dart`, registre a rota no `router.dart` (o topo do arquivo explica onde) e inclua o caminho em `test/routing/router_test.dart`.
6. Escreva os testes do ViewModel em `test/ui/<feature>/view_models/`, com fakes de `testing/fakes/`.

## Rotas

A raiz (`/`) redireciona para `/boas-vindas`. Já estão registradas: `/boas-vindas`, `/onboarding` e `/login` (essas duas com tela provisória vazia), `/galeria`, `/buscar` (rotas simples até o shell de abas), `/distribuir-pontos` e `/registrar/sono`. As demais da tabela são o **plano** da direção escura; cada rota é registrada pela tarefa da tela.

| Caminho | Tela (Figma) | Barra inferior |
| --- | --- | --- |
| `/boas-vindas` | Boas-vindas (E1) — rota inicial sem sessão | não |
| `/onboarding` | Onboarding 1–3 (D02–D04), um `PageView` | não |
| `/login` | Login (E2; erro de senha D11 é estado) | não |
| `/cadastro` | Cadastro 1 – quem vai usar (D05) | não |
| `/cadastro/cartao` | Cadastro 2 – seu cartão (D06) | não |
| `/cadastro/clube` | Cadastro 3 – seu clube, busca (D08) | não |
| `/cadastro/clube/novo` | Cadastro 3b – cadastrar meu clube (D09) | não |
| `/cadastro/passe-livre` | Cadastro 3c – passe livre (D10) | não |
| `/cadastro/conta` | Cadastro 4 – sua conta (D07) | não |
| `/perfil` | Perfil · Geral (E3), aba 1 | sim |
| `/perfil/sobre` | Perfil · Sobre mim (E4) | sim |
| `/perfil/clubes` | Perfil · Clubes / Meus clubes (D19) | sim |
| `/meu-dia` | Meu Dia (E5), aba 2 | sim |
| `/galeria` | Galeria (E7), aba 3 | sim |
| `/buscar` | Buscar (E8), aba 4 | sim |
| `/distribuir-pontos` | Distribuir pontos (E10) | não |
| `/nova-categoria` | Nova categoria (E12), diálogo em tela cheia | não |
| `/treinos` | Treinos – catálogo (E11) | não |
| `/registrar/treino/:modalidade` | Registrar treino (E9, E9b; repetido D16 é estado) | não |
| `/registrar/sono` | Registrar sono (D12) | não |
| `/registrar/alimentacao` | Registrar alimentação (D13) | não |

Não são rotas: os estados de uma mesma tela (erro de senha, galeria vazia, falha ao salvar, treino repetido), as folhas inferiores (Registrar (+) E6, editar passagem D20, visibilidade do item D17, calendário D14) e o snackbar (abra com `showModalBottomSheet` e `ScaffoldMessenger`). A splash do Android 12+ (D01) é nativa, não uma rota Flutter.

## Como implementar uma tela do Figma

1. Abra a tarefa no Scrum Board do Notion: ela traz o nome e o node-id da tela na seção "Direção do cliente (escura, neon)".
2. Leia a tela pelo MCP do Figma (`get_design_context` com o node-id, sempre com screenshot) ou pelo próprio Figma. O código que o MCP devolve é React/Tailwind de referência: traduza para widgets Flutter com layout (`Column`, `Row`, `Padding`), não com posições absolutas.
3. Troque todo valor do Figma pelo token correspondente (`escuro/neon` → `FutLikeDarkColors.neon`, raio 16 → `FutLikeRadii.cartao`). Valor que não existe nos tokens entra no arquivo de tema, não na tela.
4. Imagens e ícones: baixe os assets que a tela usa (as URLs do MCP expiram em 7 dias). Ícone vai para `assets/icons/` e para o enum `FutLikeIcone`; foto e ilustração vão para `assets/images/`.
5. Leia as anotações ao lado da tela no Figma (ex.: "E12 · Quando aparece", "E4 · Cabeçalho recolhido"): elas descrevem comportamento e animação.

## Git

### Branches

Base: `main`. Trabalho em `feature/<descricao>`, `fix/<descricao>` ou `chore/<descricao>`, em kebab-case (ex.: `feature/tela-partidas`).

### Commits

Formato `tipo(escopo): descrição`, em português e no presente:

```
feat(partidas): adiciona tela de detalhe
fix(perfil): corrige foto que não carregava
test(partidas): cobre erro ao carregar lista
docs: atualiza guia de desenvolvimento
```

| Tipo | Uso |
| --- | --- |
| `feat` | funcionalidade nova |
| `fix` | correção de bug |
| `refactor` | mudança de código sem mudar comportamento |
| `test` | só testes |
| `docs` | só documentação |
| `ci` | pipeline de CI |
| `chore` | configuração, dependências, tarefas gerais |

### Pull requests

Todo PR segue `.github/PULL_REQUEST_TEMPLATE.md`, descreve o que mudou e como testar, e precisa do CI verde para ser mesclado.
