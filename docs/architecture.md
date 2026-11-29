# Arquitetura — FutLike

O app segue MVVM com Riverpod. Este documento prevalece sobre qualquer outra convenção.

## Camadas

```
Screen → ViewModel → Repository → Service → API / Firebase / SDK
```

| Camada | Responsabilidade | Não pode |
| --- | --- | --- |
| **Screen** | Montar a interface a partir do estado do ViewModel e repassar ações do usuário. | Acessar Repository, Service ou API. Conter regra de negócio. |
| **ViewModel** | Guardar o estado da tela (carregando, dados, erro) e expor ações. Chama Repositories. | Importar widgets do Flutter, falar com Services diretamente. |
| **Repository** | Saber *o que* fazer com os dados: combinar fontes, converter para Models, aplicar regras, cache. | Conhecer detalhes de HTTP/SDK. |
| **Service** | Saber *como* falar com a fonte (HTTP, Firebase, SDK). Devolve dados crus. | Conter regra de negócio. |
| **Model** | Representar dados do domínio (ex.: partida, time, jogador). | Depender da interface. |

O fluxo de dependência é só para a direita. Uma camada nunca importa uma camada à sua esquerda.

## Injeção de dependências

Cada Service, Repository e ViewModel é exposto por um provider do Riverpod. Os testes trocam Repositories e Services por fakes de `testing/fakes/` via `overrides` do `ProviderScope`.

## Estrutura de pastas

```
lib/
├── config/                  # configuração global (ambiente, constantes do app)
├── data/
│   ├── models/              # modelos de dados
│   ├── repositories/        # acesso a dados (o quê)
│   └── services/            # comunicação com API/SDK (como)
├── routing/
│   ├── routes.dart          # constantes de caminho
│   └── router.dart          # registro das rotas (go_router)
├── ui/
│   ├── core/
│   │   └── shared/
│   │       ├── themes/      # tokens de design e ThemeData
│   │       └── widgets/     # widgets usados por mais de uma feature
│   └── <feature>/
│       ├── screens/
│       ├── view_models/
│       └── widgets/         # widgets usados só por esta feature
└── utils/                   # auxiliares genéricos de verdade

test/                        # espelha lib/
testing/
└── fakes/                   # fakes escritos à mão, um por Repository/Service
assets/
└── images/
docs/
```

As pastas de plataforma (`android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/`) são geradas pelo Flutter e só mudam com pedido explícito.

## Features

Cada feature do app ganha uma pasta em `lib/ui/<feature>/`. As telas vêm da seção "Direção do cliente (escura, neon)" do Figma (node `149:717`); entre parênteses, o código da tela e o node-id. Nenhuma pasta de feature foi criada ainda: cada uma nasce com a primeira tarefa dela.

| Feature | Pasta | Telas no Figma |
| --- | --- | --- |
| Entrada | `lib/ui/entrada/` | Splash Android 12+ (D01 `220:1084`, nativa); Boas-vindas (E1 `150:706`); Onboarding 1–3 (D02 `220:1095`, D03 `220:1141`, D04 `220:1172`); Login (E2 `150:738`) e erro de senha (D11 `220:1521`); Cadastro: quem vai usar (D05 `220:1203`), seu cartão (D06 `220:1231`), seu clube/busca (D08 `220:1351`), cadastrar meu clube (D09 `220:1407`), passe livre (D10 `220:1471`), sua conta (D07 `220:1304`) |
| Perfil | `lib/ui/perfil/` | Perfil Geral (E3 `151:734`); Sobre mim (E4 `153:754`); Clubes / Meus clubes (D19 `226:2093`) e editar passagem (D20 `226:2190`); Distribuir pontos (E10 `161:926`); Nova categoria (E12 `199:1140`) |
| Meu Dia | `lib/ui/meu_dia/` | Meu Dia (E5 `156:774`); folha Registrar (+) (E6 `157:794`); Treinos/catálogo (E11 `185:988`); Registrar treino (E9 `161:854`, E9b `193:1088`) e treino repetido (D16 `226:1871`); Registrar sono (D12 `226:1656`); Registrar alimentação (D13 `226:1709`); Calendário (D14 `226:1775`); Falha ao salvar (D15 `226:1855`) |
| Galeria | `lib/ui/galeria/` | Galeria (E7 `157:951`); visibilidade do item (D17 `226:1946`); Galeria vazia (D18 `226:2061`) |
| Buscar | `lib/ui/buscar/` | Buscar (E8 `160:855`) |

A barra de navegação inferior tem cinco posições, nesta ordem: **Perfil, Meu Dia, Registrar (+), Galeria, Buscar**. As quatro abas são destinos; o Registrar (+) abre a folha inferior E6. A feature Entrada e as telas de registro em tela cheia ficam fora da barra.

Componentes escuros do Figma (frames "Componentes escuros" `149:718` e "Carta e Treinos · componentes" `180:1128`), que vão para `lib/ui/core/shared/widgets/` porque aparecem em mais de uma feature: Barra de navegação escura (`155:816`), Botão primário · ação (padrão e celebração, `215:1088`), Carta do atleta com as cinco categorias (`183:960`), Linha de treino recente (`183:1046`), Card de treino (`183:1031`) e os recortes de treino (`180:1135`–`180:1146`). Logo e marca já estão em `shared/widgets/`.

Os fluxos Responsável e Perfil público ainda não têm versão escura no Figma.
