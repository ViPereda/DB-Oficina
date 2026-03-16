# 🛠️ Sistema de Banco de Dados para Oficina Mecânica

Um projeto de banco de dados relacional completo e otimizado para gerenciar todas as operações de uma oficina mecânica. O sistema abrange desde o cadastro de clientes e veículos até o controle de estoque de peças, emissão de Ordens de Serviço (OS) e gestão de pagamentos.

## 🎯 Objetivo do Projeto
Criar uma modelagem de dados robusta que garanta a integridade das informações e automatize rotinas diárias da oficina, evitando erros humanos no cálculo de serviços e no controle de estoque.

## ✨ Principais Funcionalidades

* **Gestão de Clientes e Veículos:** Controle de clientes (Pessoa Física e Jurídica) e vínculo com veículos, incluindo um histórico de posse (quem foi o dono anterior do carro).
* **Controle de Estoque Inteligente:** Monitoramento de peças com definição de estoque mínimo para emissão de alertas de compra.
* **Ordens de Serviço (OS) Detalhadas:** Registro de diagnósticos, mecânicos responsáveis, peças utilizadas e mão de obra aplicada.
* **Módulo Financeiro:** Controle de pagamentos vinculados às Ordens de Serviço (Status: Pendente, Pago, Cancelado).
* **Consultas Estratégicas (BI):** Queries preparadas para responder a perguntas de negócio, como faturamento por mecânico, valor investido em estoque e clientes corporativos.

## 💻 Tecnologias Utilizadas

* **SGBD:** MySQL
* **Modelagem:** Diagrama EER (Entidade-Relacionamento Estendido).
* **Linguagem:** SQL.

## 🗂️ Estrutura do Banco de Dados (Schema)

O banco de dados é composto pelas seguintes tabelas principais:

1. `Cliente`: Dados de pessoas físicas e jurídicas.
2. `Veiculo`: Dados dos automóveis (Placa, Chassi, Marca).
3. `Cliente_Veiculo`: Tabela associativa que guarda o histórico de quem é/foi dono de qual carro.
4. `Funcionario`: Cadastro dos mecânicos e atendentes.
5. `Fornecedor`: Empresas que fornecem as peças.
6. `Peca`: Catálogo de peças, preços e controle de estoque.
7. `Servico`: Tabela de preços de mão de obra.
8. `Ordem_Servico`: O coração do sistema, centralizando o atendimento.
9. `Itens_OS_Pecas` e `Itens_OS_Servicos`: Tabelas associativas (N:M) que detalham o que foi gasto na OS.
10. `Pagamento`: Gestão de recebimentos.

### 🗺️ Diagrama EER

```mermaid
erDiagram
    CLIENTE ||--o{ CLIENTE_VEICULO : "possui"
    VEICULO ||--o{ CLIENTE_VEICULO : "pertence a"
    VEICULO ||--o{ ORDEM_SERVICO : "recebe"
    FUNCIONARIO ||--o{ ORDEM_SERVICO : "responsável por"
    FORNECEDOR ||--o{ PECA : "fornece"
    ORDEM_SERVICO ||--o{ ITENS_OS_PECAS : "contém"
    PECA ||--o{ ITENS_OS_PECAS : "usada em"
    ORDEM_SERVICO ||--o{ ITENS_OS_SERVICOS : "inclui"
    SERVICO ||--o{ ITENS_OS_SERVICOS : "executado em"
    ORDEM_SERVICO ||--o{ PAGAMENTO : "gera"
