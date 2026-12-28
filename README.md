# HelpDesk-TI-Sistema-de-Controle-de-Chamados

# Sistema de Controle de Chamados de TI

## 📌 Sobre o projeto

Este projeto tem como objetivo desenvolver um banco de dados para um sistema de controle de chamados de Tecnologia da Informação (TI).

A proposta é registrar problemas técnicos relatados pelos usuários, armazenar informações sobre os técnicos responsáveis e acompanhar a situação dos chamados.

O projeto foi desenvolvido como prática de estudos em banco de dados relacionais e SQL.

## 🎯 Objetivos

- Criar e organizar tabelas relacionadas ao atendimento de TI.
- Aplicar chaves primárias e estrangeiras.
- Estabelecer relacionamentos entre usuários, técnicos e chamados.
- Realizar consultas para recuperar e filtrar informações.
- Praticar comandos SQL para manipulação e consulta de dados.
- Documentar a estrutura do banco de dados.

## 🛠️ Tecnologias utilizadas

- **MySQL:** criação e gerenciamento do banco de dados.
- **MySQL Workbench:** execução de comandos SQL e administração do banco.
- **SQL:** criação de tabelas, consultas e manipulação de registros.
- **diagrams.net (draw.io):** elaboração do diagrama entidade-relacionamento, caso utilizado.

## 🗄️ Estrutura do banco de dados

O banco de dados é composto por três tabelas principais:

### 1. USUARIOS

Armazena os dados dos usuários que abrem chamados.

- `id_usuario`: identificador do usuário (chave primária).
- `nome`: nome do usuário.
- `setor`: setor ao qual o usuário pertence.

### 2. TECNICOS

Armazena informações sobre os técnicos de TI.

- `id_tecnico`: identificador do técnico (chave primária).
- `nome`: nome do técnico.
- `especialidade`: área de especialidade do técnico.

### 3. CHAMADOS

Armazena as informações dos problemas relatados.

- `id_chamado`: identificador do chamado (chave primária).
- `id_usuario`: usuário que abriu o chamado (chave estrangeira).
- `id_tecnico`: técnico responsável pelo atendimento, quando atribuído (chave estrangeira opcional).
- `descricao`: descrição do problema.
- `prioridade`: nível de prioridade do chamado.
- `status`: situação atual do atendimento.
- `data_abertura`: data e hora de abertura.

## 🔗 Relacionamentos

- **USUARIOS → CHAMADOS:** um usuário pode abrir vários chamados, e cada chamado pertence a um usuário.
- **TECNICOS → CHAMADOS:** um técnico pode atender vários chamados, e um chamado pode estar sem técnico atribuído inicialmente.

As chaves estrangeiras são utilizadas para manter a integridade dos relacionamentos entre as tabelas.

## 💻 Consultas SQL

O projeto pode incluir consultas para:

- Listar todos os chamados cadastrados.
- Filtrar chamados por status.
- Consultar chamados de alta prioridade.
- Relacionar chamados com os nomes dos usuários utilizando `INNER JOIN`.
- Contar chamados por status com `COUNT()` e `GROUP BY`.
- Identificar chamados que ainda não possuem técnico atribuído.

As consultas estão organizadas no arquivo `sql/consultas.sql`.

## 📁 Estrutura dos arquivos

```text
projeto-chamados-ti/
├── README.md
├── sql/
│   ├── dump_controle_chamado.sql
│   ├── consultas.sql
│   └── criacao_tabelas.sql
├── documentacao/
│   └── projeto.pdf
└── diagramas/
    └── diagrama-er.png
```

### Arquivos do projeto

- **`dump_controle_chamado.sql`:** exportação da estrutura e dos dados do banco.
- **`consultas.sql`:** consultas SQL documentadas.
- **`criacao_tabelas.sql`:** comandos para criação do banco e das tabelas.
- **`projeto.pdf`:** documentação detalhada do projeto.
- **`diagrama-er.png`:** representação visual das entidades e dos relacionamentos.

Os nomes e caminhos acima são uma sugestão de organização. Ajuste-os conforme os arquivos realmente existentes no repositório.

## ▶️ Como utilizar o projeto

1. Instale o MySQL Server e o MySQL Workbench.
2. Clone ou baixe este repositório.
3. Abra o MySQL Workbench e conecte-se ao servidor.
4. Importe o arquivo `dump_controle_chamado.sql` ou execute os scripts de criação e inserção de dados.
5. Abra `sql/consultas.sql` para visualizar e executar as consultas.
6. Consulte a documentação e o diagrama para entender a estrutura do banco.

> **Atenção:** antes de importar o dump, confira se ele corresponde à versão atual do projeto e se o banco de destino está correto.

## 📚 Aprendizados

Durante o desenvolvimento, são praticados conceitos como:

- Modelagem de banco de dados relacional.
- Entidades, atributos e relacionamentos.
- Chaves primárias e estrangeiras.
- Normalização básica.
- Comandos SQL para criação, consulta e atualização de dados.
- Consultas com filtros, junções e agrupamentos.
- Documentação e organização de um projeto técnico.

## 📌 Status do projeto

Projeto de estudos em desenvolvimento, com foco na prática de SQL e nos fundamentos de bancos de dados relacionais.

---

Desenvolvido para fins educacionais e para compor um portfólio de estudos em Tecnologia da Informação.
