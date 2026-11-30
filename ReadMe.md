# Regras de Negócio

As regras de negócio descritas abaixo definem as restrições estruturais, operacionais e de integridade do banco de dados da plataforma de distribuição digital de jogos:

1. **Unicidade de Conta do Usuário (`USUARIO`):** Cada usuário cadastrado na plataforma deve possuir um `nickname` e um `email` exclusivos, não sendo permitido que dois usuários compartilhem o mesmo apelido ou endereço de e-mail.

2. **Controle Financeiro da Carteira (`USUARIO`):** O saldo da carteira digital do usuário (`saldo_carteira`) inicia em zero (`0.00`) no momento do cadastro e nunca pode assumir valores negativos.

3. **Vínculo Obrigatório com Empresa Desenvolvedora (`EMPRESA` e `JOGO`):** Todo jogo publicado no catálogo deve estar obrigatoriamente associado a uma única empresa desenvolvedora (`id_empresa`), enquanto uma mesma empresa pode desenvolver diversos jogos.

4. **Classificação por Gêneros (`JOGO` e `GENERO`):** Um jogo pode ser classificado em vários gêneros simultaneamente (ex: Ação, RPG, Indie) e um gênero pode agrupar múltiplos jogos, devendo cada jogo possuir ao menos um gênero vinculado (`JOGO_GENERO`).

5. **Hierarquia entre Jogo Base e DLC (`JOGO` — Autorrelacionamento):** Um jogo pode ser cadastrado como título principal (`id_jogo_base` nulo) ou como conteúdo adicional/DLC (`id_jogo_base` preenchido), caso em que deve referenciar obrigatoriamente um jogo base já existente no catálogo.

6. **Dependência Existencial de Conquistas (`JOGO` e `CONQUISTA` — Entidade Fraca):** Cada conquista pertence exclusivamente a um único jogo e é identificada em conjunto com ele (`id_jogo`, `id_conquista`); caso o jogo seja excluído do sistema, todas as suas conquistas são removidas automaticamente.

7. **Posse Única na Biblioteca e Histórico de Preço (`USUARIO`, `JOGO` e `BIBLIOTECA`):** Um usuário pode adquirir cada jogo apenas uma vez para sua biblioteca pessoal, registrando a data da compra (`data_compra`) e o valor efetivamente pago (`preco_pago`), que permanece inalterado mesmo se o preço base do jogo (`preco_base`) sofrer alterações futuras.

8. **Avaliação Condicionada à Posse (`BIBLIOTECA`):** Um usuário só pode atribuir uma nota de avaliação (`nota_avaliacao`) a um jogo que esteja presente em sua biblioteca, sendo a avaliação opcional (valor nulo permitido) e restrita a uma escala inteira de `1` a `5`.

9. **Desbloqueio de Conquistas Condicionado à Biblioteca (`BIBLIOTECA`, `CONQUISTA` e `USUARIO_CONQUISTA`):** Um usuário só pode desbloquear conquistas referentes a jogos que já possua em sua biblioteca, podendo registrar cada conquista de um mesmo jogo no máximo uma única vez.

10. **Cálculo Dinâmico de Métricas Derivadas (`JOGO` e `USUARIO`):** A nota média de um jogo (`nota_media`) e a pontuação total de experiência de um usuário (`xp_total`) não são informadas manualmente, sendo obtidas dinamicamente a partir da média das avaliações registradas na biblioteca e da soma dos `pontos_xp` das conquistas desbloqueadas, respectivamente.

# Dicionário de Dados

**Legenda:** PK = chave primária; FK = chave estrangeira; NN = `NOT NULL`; UK = valor único.

## USUARIO

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_usuario` | `INT UNSIGNED` | PK, NN | Identificador do usuário. |
| `nickname` | `VARCHAR(50)` | NN, UK | Apelido do usuário. |
| `email` | `VARCHAR(255)` | NN, UK | E-mail do usuário. |
| `senha_hash` | `VARCHAR(255)` | NN | Hash da senha. |
| `data_cadastro` | `DATETIME` | NN, padrão: data e hora atuais | Data do cadastro. |
| `saldo_carteira` | `DECIMAL(12,2)` | NN, padrão: 0,00; não negativo | Saldo da carteira. |

## EMPRESA

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_empresa` | `INT UNSIGNED` | PK, NN | Identificador da empresa. |
| `nome` | `VARCHAR(150)` | NN, UK | Nome da empresa. |

## JOGO

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_jogo` | `INT UNSIGNED` | PK, NN | Identificador do jogo. |
| `titulo` | `VARCHAR(200)` | NN | Título do jogo. |
| `data_lancamento` | `DATE` | NN | Data de lançamento. |
| `preco_base` | `DECIMAL(10,2)` | NN, não negativo | Preço atual de catálogo. |
| `id_empresa` | `INT UNSIGNED` | NN, FK → `EMPRESA.id_empresa` | Empresa desenvolvedora. |
| `id_jogo_base` | `INT UNSIGNED` | Aceita `NULL`; FK → `JOGO.id_jogo` | Jogo base ao qual a DLC está vinculada. |

## GENERO

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_genero` | `INT UNSIGNED` | PK, NN | Identificador do gênero. |
| `nome` | `VARCHAR(80)` | NN, UK | Nome do gênero. |

## JOGO_GENERO

A PK é composta por `(id_jogo, id_genero)`.

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_jogo` | `INT UNSIGNED` | Parte da PK, NN; FK → `JOGO.id_jogo` | Jogo classificado. |
| `id_genero` | `INT UNSIGNED` | Parte da PK, NN; FK → `GENERO.id_genero` | Gênero associado ao jogo. |

## CONQUISTA

A PK é composta por `(id_jogo, id_conquista)`.

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_jogo` | `INT UNSIGNED` | Parte da PK, NN; FK → `JOGO.id_jogo`, com exclusão em cascata | Jogo ao qual a conquista pertence. |
| `id_conquista` | `INT UNSIGNED` | Parte da PK, NN | Identificador da conquista dentro do jogo. |
| `titulo` | `VARCHAR(150)` | NN | Título da conquista. |
| `pontos_xp` | `INT UNSIGNED` | NN | Pontos de experiência concedidos. |

## BIBLIOTECA

A PK é composta por `(id_usuario, id_jogo)`.

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_usuario` | `INT UNSIGNED` | Parte da PK, NN; FK → `USUARIO.id_usuario` | Usuário proprietário. |
| `id_jogo` | `INT UNSIGNED` | Parte da PK, NN; FK → `JOGO.id_jogo` | Jogo adquirido. |
| `data_compra` | `DATETIME` | NN, padrão: data e hora atuais | Data da compra. |
| `preco_pago` | `DECIMAL(10,2)` | NN, não negativo | Valor pago na compra. |
| `horas_jogadas` | `DECIMAL(10,2)` | NN, padrão: 0,00; não negativo | Horas jogadas pelo usuário. |
| `nota_avaliacao` | `TINYINT UNSIGNED` | Aceita `NULL`; quando preenchida, de 1 a 5 | Avaliação opcional do jogo. |

## USUARIO_CONQUISTA

A PK é composta por `(id_usuario, id_jogo, id_conquista)`.

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_usuario` | `INT UNSIGNED` | Parte da PK, NN e da FK composta para `BIBLIOTECA` | Usuário que desbloqueou a conquista. |
| `id_jogo` | `INT UNSIGNED` | Parte da PK, NN e das duas FKs compostas | Jogo da conquista. |
| `id_conquista` | `INT UNSIGNED` | Parte da PK, NN e da FK composta para `CONQUISTA` | Conquista desbloqueada. |
| `data_desbloqueio` | `DATETIME` | NN, padrão: data e hora atuais | Data do desbloqueio. |

As FKs compostas são `(id_usuario, id_jogo)` → `BIBLIOTECA` e `(id_jogo, id_conquista)` → `CONQUISTA`; ambas têm exclusão em cascata.

**Atributos derivados:** `xp_total` e `nota_media` aparecem no MER, mas não são colunas físicas. São calculados, respectivamente, pela soma dos pontos das conquistas desbloqueadas e pela média das avaliações.

# Iniciar o projeto

#### Subir o container

- docker compose up -d

#### Parar o container

- docker compose down

#### Ver os containers up

- docker compose ps

#### Logs

- docker compose logs -f mysql

#### Acessar o banco via terminal

- docker compose exec mysql mysql -u bcd_app -p bcd_projeto_final

#### Ver as tabelas

- SHOW TABLES;

#### Apagar o container e os volumes

- docker compose down -v