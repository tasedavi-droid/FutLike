# Decisões — FutLike

Registro das decisões técnicas do projeto e do motivo de cada uma. Não reverta uma decisão daqui sem combinar com o time; quando uma decisão mudar, registre a nova entrada e marque a antiga como substituída.

Formato de cada entrada:

```
## AAAA-MM-DD — Título curto
**Decisão:** o que foi decidido.
**Motivo:** por que.
**Alternativas consideradas:** o que foi descartado e por quê.
```

---

## 2026-11-06 — Arquitetura MVVM com Riverpod
**Decisão:** camadas Screen → ViewModel → Repository → Service, com estado e injeção de dependências pelo `flutter_riverpod`.
**Motivo:** separa interface, estado e acesso a dados, e permite trocar Repositories e Services por fakes nos testes via `ProviderScope.overrides`.
**Alternativas consideradas:** Provider, BLoC.

## 2026-11-06 — Navegação com go_router
**Decisão:** rotas declarativas com `go_router`, caminhos centralizados em `Routes`.
**Motivo:** suporte a rotas aninhadas, abas com estado preservado e deep links.
**Alternativas consideradas:** Navigator 2.0 direto, auto_route.

## 2026-11-06 — Versão do Flutter fixada pelo FVM
**Decisão:** a versão do Flutter fica em `.fvmrc` e todos os comandos rodam via `fvm`.
**Motivo:** garantir que todo o time e o CI compilem com a mesma versão.
**Versão:** Flutter 3.41.7 / Dart 3.11.5 (mesma versão usada nos outros projetos do time).

## 2026-11-06 — Plataformas e identificador do app
**Decisão:** projeto criado só para Android e iOS, com org `com.futlike` (applicationId/bundle ID `com.futlike.futlike`).
**Motivo:** é um app mobile; o design oficial é para Android.
**Observação:** o identificador é provisório até o cliente confirmar o definitivo. Ele precisa ser fixado antes da primeira publicação nas lojas, porque não pode mudar depois.

## 2026-11-06 — Fakes escritos à mão nos testes
**Decisão:** testes usam fakes em `testing/fakes/`; sem `mockito` ou `mocktail`.
**Motivo:** fakes reutilizáveis são mais legíveis e não quebram com refatorações internas.

## 2026-11-06 — Tipografia do Figma
**Decisão:** duas famílias, **embutidas no app** em `assets/fonts/` e declaradas no `pubspec.yaml`: Big Shoulders Display (pesos 500, 800 e 900) e Archivo (600 e 700). As licenças OFL ficam ao lado e são registradas em `lib/config/licencas_fontes.dart`. Os estilos de `FutLikeFonts` espelham os estilos de texto do Figma.
**Por que não `google_fonts`:** o pacote não tem mais a "Big Shoulders Display" (só a "Big Shoulders", com outro desenho), e baixaria as fontes em tempo de execução, inclusive nos testes. Os arquivos da Archivo são os mesmos do Google Fonts; os da Big Shoulders Display vêm do repositório oficial da fonte (`xotypeco/big_shoulders`).
**Espaçamento entre letras:** no Figma ele é percentual. Na tabela abaixo está o valor do Figma; em `FutLikeFonts` ele está convertido para pixels (`Rotulo`: 4% de 12 = 0,48).

| Figma | Família | Peso | Tamanho | Altura de linha | Espaçamento entre letras (%) |

| --- | --- | --- | --- | --- | --- |
| `Titulo/Nome` | Big Shoulders Display | 900 | 44 | 0.92 | 0 |
| `Titulo/Onboarding` | Big Shoulders Display | 900 | 40 | 0.92 | 0 |
| `Titulo/Pagina` | Big Shoulders Display | 900 | 32 | 0.92 | 0 |
| `Numero/Nivel` | Big Shoulders Display | 900 | 88 | 0.88 | 0 |
| `Numero/G` | Big Shoulders Display | 900 | 40 | 0.90 | 0 |
| `Numero/M` | Big Shoulders Display | 800 | 30 | 0.90 | 0 |
| `Numero/P` | Big Shoulders Display | 500 | 24 | 0.90 | 0 |
| `Clube/Faixa` | Big Shoulders Display | 900 | 22 | 1.0 | 3 |
| `Rotulo` | Archivo | 600 | 12 | 16 px | 4 |
| `Corpo` | Archivo | 600 | 14 | 20 px | 0 |
| `Corpo/Forte` | Archivo | 700 | 15 | 20 px | 0 |

Dois estilos aparecem em várias telas mas não existem como estilo de texto no Figma; foram criados em `FutLikeFonts` com os valores das telas: `secao` (títulos de seção, Big Shoulders Display 800, 16, 14%) e `botao` (rótulo dos botões grandes, Big Shoulders Display 900, 20, 8%).

**Motivo:** são os estilos definidos no design oficial.

## 2026-11-06 — Ícones em SVG exportados do Figma
**Decisão:** os ícones são os SVGs do próprio Figma, em `assets/icons/`, desenhados com `flutter_svg` pelo widget `FutLikeIcon` (enum `FutLikeIcone`). Cada ícone tem uma cor só, aplicada pelo widget.
**Motivo:** fica idêntico ao design. Os ícones do Figma seguem o desenho dos Material Icons, mas são componentes próprios do arquivo.
**Alternativas consideradas:** `phosphor_flutter` (visual diferente) e `Icons.*` do Material (visual diferente e mistura de estilos).

## 2026-11-06 — Dependências iniciais
**Decisão:** `flutter_riverpod`, `go_router` e `flutter_svg`.
**Motivo:** estado/injeção de dependências, navegação e ícones, conforme as decisões acima.

## 2026-11-06 — Tema por clube
**Decisão:** o app tem um tema de cores por clube. As cores variáveis ficam num objeto de tema do clube; as fixas ficam em `FutLikeColors`. Telas e widgets leem as variáveis do tema do clube atual, nunca um valor fixo.
**Motivo:** o Figma usa modos de variável por clube (o perfil do atleta aparece em verde, azul e vinho).

Cores que mudam por clube (valores dos três exemplos do Figma):

| Variável | Estrela do Vale (verde) | Clube azul | Clube vinho |
| --- | --- | --- | --- |
| `cor/marca` | `#1F7A3D` | `#1B4FA8` | `#8E1B3A` |
| `cor/marca-escura` | `#16602F` | `#143A7E` | `#6B1229` |
| `cor/papel` | `#F4F7F2` | `#F3F6FA` | `#FAF4F5` |
| `cor/celula-vazia` | `#E9EEE6` | `#E6ECF4` | `#F0E6E8` |
| `cor/filete` | `#C7CFC6` | `#C5CEDA` | `#D7C8CB` |

Cores fixas:

| Variável | Valor |
| --- | --- |
| `cor/tinta` | `#14213D` |
| `cor/tinta-suave` | `#4A5A70` |
| `cor/sobre-marca` | `#FFFFFF` |
| `cor/destaque` | `#FFD21F` |
| `cor/sobre-destaque` | `#14213D` |
| `cor/hoje` | `#D7263D` |
| `cor/erro` | `#BA1A1A` |
| `cor/nav-fundo` | `#14213D` |
| `cor/nav-texto` | `#B8C2D6` |

**Em código:** `FutLikeClubTheme` (`ThemeExtension`) com os três temas acima (`verde`, `azul`, `vinho`). O tema do app inteiro vem do `temaDoClubeProvider`.

**Em aberto:** as telas de cadastro ("Novo clube", "Passe livre") mostram uma paleta com cerca de 12 cores para escolher. Só os três temas acima têm os cinco valores definidos no Figma. Para as demais cores, é preciso pedir ao design os valores de `marca-escura`, `papel`, `celula-vazia` e `filete`, ou definir uma regra para derivá-los da cor escolhida.

## 2026-11-11 — Código de interface só com cores e fontes durante a prototipação
**Substituída em 2026-11-29** pela entrada "Direção escura (neon) adotada": a fundação de interface (tokens, fontes, tema, ícone, logo e marca) entrou no código e as telas passam a ser implementadas por tarefas.
**Decisão:** enquanto as telas e os componentes são prototipados no Figma, o código não tem telas, widgets compartilhados, catálogo de widgets nem tokens de espaçamento, arredondamento, tamanhos e sombras. Ficam só `FutLikeColors`, `FutLikeClubTheme`, `FutLikeFonts`, `FutLikeTheme` e o `temaDoClubeProvider`, além de uma rota inicial vazia. Os SVGs de ícone e as fontes continuam em `assets/`.
**Motivo:** o design ainda vai mudar; manter telas e componentes feitos sobre uma versão provisória do Figma faria o time ajustar ou refazer código a cada rodada.
**Observação:** as decisões de ícones e de tema por clube continuam valendo; o widget de ícone e os tokens restantes voltam junto com as primeiras telas.

## 2026-11-29 — Direção escura (neon) adotada
**Decisão:** o app segue a seção "Direção do cliente (escura, neon)" da página "Telas" do Figma (node `149:717`), escolhida pelo cliente. O tema do app passa a ser `FutLikeTheme.escuro()`. A primeira direção (clara, por clube) continua no Figma e no código (`FutLikeTheme.light`, `FutLikeColors`, `FutLikeFonts`, `FutLikeClubTheme`) só como referência; não é usada nas telas.
**Motivo:** pedido do cliente. A direção escura cobre entrada, perfil e carta, registro de treino, galeria e busca.
**Alternativas consideradas:** manter as duas direções com troca de tema. Descartada: o design escuro muda layout e componentes, não só cores.

Cores (variáveis `escuro/*` do Figma, em `FutLikeDarkColors`):

| Variável | Valor | Uso |
| --- | --- | --- |
| `escuro/fundo` | `#0A1016` | fundo das telas e dos campos |
| `escuro/superficie` | `#111B23` | cartões, barra de navegação, folhas inferiores |
| `escuro/superficie-2` | `#172430` | superfície sobre superfície (chips, opções) |
| `escuro/borda` | `#26384A` | bordas, divisores, trilho de progresso |
| `escuro/texto` | `#F2F5F7` | texto principal e ícones |
| `escuro/texto-suave` | `#9BA8B4` | texto secundário, placeholders, destinos inativos |
| `escuro/neon` | `#8BE22C` | ação e destaque |
| `escuro/sobre-neon` | `#0A1016` | texto sobre o neon |
| `escuro/amarelo` | `#F5D90A` | célula de destaque do logo |
| `cor/erro` | `#BA1A1A` | erro (a mesma da direção clara) |

Valores sem variável no Figma, tirados dos componentes: degradê do botão primário `#A6F03A → #5FC21E` (`gradienteNeon`); degradê metálico do número da carta `#FFFFFF → #C9D1D9 (45%) → #7D8792 (55%) → #F2F5F7` (`gradienteMetalico`, aplicado com `ShaderMask`); halo neon (neon a 33% sumindo, `haloNeon`); borda do botão contornado sobre foto (`escuro/texto` a 45%) e do cartão de vidro (`escuro/texto` a 12%).

**Tipografia:** a direção escura não tem estilos de texto no Figma. `FutLikeDarkFonts` reúne os estilos que se repetem nas telas, nomeados pelo uso (`tituloCartao` = Big Shoulders Display 900/23, `botao` = Archivo 700/17 com 4%, `rotuloForte` = Archivo 700/12 etc.). Ela usa pesos e famílias novos, embutidos em `assets/fonts/`:

| Fonte | Uso | Origem |
| --- | --- | --- |
| Archivo 400 (Regular) | corpo, campos | repositório oficial `Omnibus-Type/Archivo` |
| Archivo 900 itálico (Black Italic) | marca "FUTLIKE", número e posição da carta | repositório oficial `Omnibus-Type/Archivo` |
| Barlow Condensed 900 itálico (Black Italic) | "NOVA CATEGORIA!", botão de celebração, placas de categoria | `google/fonts` (`ofl/barlowcondensed`) |

As três são OFL; a licença da Barlow Condensed está em `assets/fonts/OFL-BarlowCondensed.txt` e registrada em `lib/config/licencas_fontes.dart` (a da Archivo já estava).

**Espaçamentos e arredondamentos:** entram agora, em `futlike_spaces.dart` (`FutLikeSpaces`, `FutLikeRadii`), antes das telas, para os três desenvolvedores usarem os mesmos valores em paralelo. Raios do Figma: 8 (miniatura), 10 (célula de dia), 12 (campo), 16 (cartão), 20 (cartão de vidro e folha inferior), 28 (pílula).

**Ícones e marca:** o widget `FutLikeIcon` (enum `FutLikeIcone`) e os widgets `LogoFutLike` e `MarcaFutLike` entram em `shared/widgets/`, porque já são usados por mais de uma feature (Entrada e Perfil; o ícone por todas). Os ícones da barra escura têm o mesmo desenho dos SVGs que já existiam; entraram só `mais_opcoes.svg`, `chevron.svg` e o logo `assets/images/logo_futlike_escuro.svg`.

**Tema por clube:** na direção escura a cor de ação é sempre o neon; o app não muda de cor por clube. O clube aparece no escudo e no nome. Na busca (E8), o quadrado com o número da camisa usa a `cor/marca` do clube (verde, azul ou vinho), lida de `FutLikeClubTheme`.

## 2026-11-29 — Galeria de cada usuário
**Decisão:** cada atleta vê e gerencia só a própria galeria e escolhe a visibilidade de cada item (privado ou público). O repositório busca os itens pelo atleta logado; não existe galeria compartilhada. Itens públicos aparecem no perfil público e na busca.
**Motivo:** pedido do cliente: "a galeria vai depender de cada usuário".

## 2026-11-29 — Navegação inferior com Registrar (+)
**Decisão:** a barra de navegação escura tem cinco posições: Perfil, Meu Dia, **Registrar (+)**, Galeria, Buscar. As quatro abas ficam num `StatefulShellRoute`; o Registrar (+) não é aba nem rota: abre a folha inferior "Registrar" (E6) por cima da aba atual.
**Motivo:** é o componente "Barra de navegacao escura" do Figma (variantes `Destino=...`, sem variante para o Registrar).

## Pendentes

- Backend (API própria, Firebase, outro).
- ApplicationId/bundle ID definitivo.
- Paleta completa de cores de clube (ver acima). Na direção escura a dúvida muda: falta definir se o escudo de cada clube tem cor própria (no Figma todos os escudos aparecem em verde) e de onde ela vem no cadastro (Cadastro 3b, paleta de cores).
- Faixas de nível de cada categoria da carta (Base, Revelação, Destaque, Craque, Lenda): o Figma marca como "a definir".
- Fluxos sem versão escura no Figma: Responsável (R1–R6) e Perfil público (visitante). Pedir ao design antes de implementar. Até lá, tocar num atleta na busca não abre nada.
- Regras de pontuação dos registros: o Figma só mostra os valores estimados de cada tela (sono: +6). `RegrasPontos` usa esses valores fixos até a regra ser definida.
- Ícone de hábito do sono (D12): no Figma ele é um quadrado neon com a lua também em neon, então a lua não aparece. O app usa o SVG como está; confirmar com o design.
- Envio de fotos e vídeos da galeria: precisa de um pacote para escolher mídia do aparelho (ex.: `image_picker`), que ainda não foi aprovado. O botão "Adicionar" avisa que o envio chega na próxima versão.
- Botões grandes da entrada usam Archivo 700/18 sem espaçamento; o componente "Botão primário · ação" usa 700/17 com 4%. Confirmar com o design se são o mesmo botão (hoje são dois estilos: `botaoGrande` e `botao`).
- ~~Nome do app~~: resolvido em 2026-11-11, o app e o projeto se chamam "FutLike". O Figma escreve "FUTLIKE" em caixa alta.
