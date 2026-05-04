# Brinde Fácil Desktop (Delphi 11)

Aplicação desktop para gestão de brindes de fim de ano, com cadastro de funcionários e controle de tamanhos de camiseta e calçado.

## Arquitetura (resumo)

O projeto foi organizado em camadas para separar responsabilidades e facilitar manutenção:

- `Presentation`
  - Tela principal VCL (`frmPrincipal`) e interação com usuário.
  - Controller (`uFuncionarioController`) como fachada entre UI e regras de negócio.
- `Application`
  - Service (`uFuncionarioService`) com regras de negócio e validações de caso de uso.
- `Domain`
  - Entidades de domínio (`uFuncionario`, `uUniforme`) e enum/helper de tamanhos.
- `Infra`
  - Repositórios (`uFuncionarioRepository`, `uUniformeRepository`, `uHistoricoRepository`).
  - Conexão SQLite e bootstrap de banco (`uConexao`).
  - Validadores (`uValidadorCPF`, `uValidadorUniforme`).

### Princípios aplicados

- Separação por camadas (responsabilidade única por módulo).
- SOLID (regras no Service, persistência no Repository, UI desacoplada via Controller).
- Padrões usados:
  - `Repository Pattern`
  - `Controller/Façade` para a camada de apresentação.

## Modelagem de dados

- `funcionario`
  - `id`, `nome`, `cpf`, `email`, `criado_em`
- `uniforme`
  - `id`, `funcionario_id`, `tam_camiseta`, `tam_calcado`, `criado_em`
- `historico`
  - `id`, `funcionario_id`, `tabela_origem`, `operacao`, `dados_antigos`, `dados_novos`, `data_hora`

Observação: o tamanho **não** fica em `Funcionario`; ele está separado em `Uniforme`.

## Funcionalidades implementadas

- Cadastro de funcionário (CPF, nome, e-mail).
- Registro de uniforme por funcionário (tamanho camiseta e calçado).
- Edição de funcionário e uniforme.
- Exclusão de funcionário (com remoção do uniforme associado).
- Listagem de funcionários em grid.
- Pesquisa por:
  - CPF
  - Nome
  - E-mail
  - Tamanho de camiseta
  - Tamanho de calçado
- Registro de histórico para operações de inclusão, atualização e exclusão.

## Validações

- CPF válido.
- CPF único no banco.
- E-mail com formato válido.
- Tamanho de camiseta válido (`PP`, `P`, `M`, `G`, `GG`, `XG`).
- Tamanho de calçado entre `34` e `48`.

## Interface (UX)

A tela principal foi organizada em blocos:

- Cabeçalho com contexto da ação.
- Grupo de cadastro/edição.
- Grupo de filtros de pesquisa.
- Lista de resultados com seleção para edição.

Todos os componentes visuais estão definidos em **design-time** no `DFM` (sem criação dinâmica em runtime).

## Como executar

1. Abrir `src/Presentation/BrindeFacilDesktopProject.dproj` no Delphi 11.
2. Compilar e executar.
3. O banco SQLite é inicializado automaticamente na primeira execução.

## Estrutura de pastas

- `src/Application/Services`
- `src/Domain/Entities`
- `src/Domain/Enums`
- `src/Infra/Database`
- `src/Infra/Repository`
- `src/Infra/Validators`
- `src/Presentation`
- `database/scripts`
