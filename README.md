# 🚀 Gerenciamento de Monitoria Acadêmica

![UFOP Logo](https://img.shields.io/badge/Universidade-Federal%20de%20Ouro%20Preto-blue?style=for-the-badge&logo=school)  
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)  
![Database Project](https://img.shields.io/badge/Projeto-Banco%20de%20Dados%20I-green?style=for-the-badge)

Bem-vindo ao repositório do **Gerenciamento de Monitoria Acadêmica**! Este projeto foi desenvolvido como parte da disciplina de Banco de Dados I no Instituto de Ciências Exatas e Aplicadas da Universidade Federal de Ouro Preto (UFOP). O sistema visa otimizar a gestão de monitorias acadêmicas, facilitando o cadastro de alunos, monitores, professores, disciplinas, salas e o controle de inscrições, presenças e avaliações.

---

## 📝 Descrição do Projeto

Este trabalho prático implementa um sistema de gerenciamento de monitoria acadêmica utilizando PostgreSQL. Partindo de um modelo conceitual refinado, mapeamos para o modelo relacional e criamos o esquema físico com SQL. O "mini-mundo" inclui entidades como Aluno, Monitor, Professor, Disciplina, Sala, Inscrição, Presença e Avaliação, garantindo integridade e eficiência na gestão de recursos acadêmicos.

O projeto otimiza:

- Cadastro e contatos de alunos e professores.
- Gerenciamento de disciplinas e horários de monitoria.
- Controle de salas (comuns e laboratórios) e recursos.
- Inscrições, presenças e avaliações de monitores.

Sua aplicação é essencial para instituições de ensino, promovendo suporte educacional organizado e acessível.

---

## 👥 Equipe Desenvolvedora

Estamos orgulhosos de apresentar a equipe que tornou este projeto possível:

- **Carlos Gabriel de Oliveira Frazão** - 22.1.8100
- **Daniel Rodrigues Martins** - 19.1.8147
- **Vitor Angelo dos Santos** - 23.1.8113
- **Luan Ferreira Machado** - 22.1.8020
- **Kelly Barbosa Botelho** - 22.1.8053
- **Patrick Peres Nicolini** - 22.1.8103

Trabalhamos em conjunto para entregar um sistema robusto e bem modelado. 📚✨

---

## ✨ Funcionalidades Principais

- **Cadastro de Entidades**: Alunos, professores, disciplinas e monitores com validações (ex.: carga horária > 0, notas entre 0-10).
- **Gestão de Salas**: Diferenciação entre salas comuns e laboratórios, com recursos e capacidades.
- **Monitorias**: Controle de horários, duração, status (ativo/inativo) e associações com disciplinas e salas.
- **Participação e Avaliações**: Inscrições de alunos, registro de presenças (presente/falta) e avaliações de monitores com comentários.
- **Relacionamentos Integrados**: Chaves estrangeiras com CASCADE para manter a integridade dos dados.

O sistema foi projetado para ser escalável e fácil de manter, utilizando constraints como CHECK para validações lógicas.

---

## 🗂️ Estrutura do Banco de Dados

### Modelo Conceitual

Aqui está uma visão simplificada do modelo conceitual (extraído do arquivo `Modelo_Conceitual.pdf`):

![Modelo Conceitual](./assets/modeloConceitual.png)

### Modelo Relacional

O mapeamento relacional inclui tabelas como `aluno`, `professor`, `disciplina`, `monitoria`, entre outras. Veja o esquema completo no arquivo `create_database.sql`.

**Tabelas Principais** (resumo em tabela para clareza):

| Tabela         | Descrição Principal     | Chave Primária | Exemplos de Atributos |
| -------------- | ----------------------- | -------------- | --------------------- |
| **aluno**      | Cadastro de alunos      | matricula      | nome, semestre, curso |
| **professor**  | Cadastro de professores | id             | nome, departamento    |
| **disciplina** | Disciplinas oferecidas  | codigo         | nome, carga_horaria   |
| **sala**       | Salas disponíveis       | numero         | capacidade, recurso   |
| **monitoria**  | Monitorias oferecidas   | id             | duracao, status       |
| **avaliacao**  | Avaliações de monitores | id             | nota, comentario      |

Para o esquema físico completo, consulte o script SQL fornecido.

---

## 🛠️ Como Configurar e Executar

1. **Pré-requisitos**: Instale o PostgreSQL (versão 12+ recomendada).
2. **Criação do Banco**:
   - Crie um novo banco de dados: `CREATE DATABASE monitoria_academica;`
   - Execute o script SQL: `psql -U seu_usuario -d monitoria_academica -f create_database.sql`
3. **Testes**: Insira dados de exemplo e teste queries para inscrições e presenças.
4. **Visualização**: Use ferramentas como pgAdmin ou DBeaver para explorar o esquema.

---
