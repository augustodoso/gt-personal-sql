# GT Personal Platform – Scripts SQL (Projeto Final)

Este repositório contém os scripts SQL do projeto final da disciplina de **Modelagem e Banco de Dados**, baseados no minimundo **GT Personal Platform**, um sistema de gestão para personal trainer e seus alunos.

## 📌 Tecnologias

- Banco de dados relacional: MySQL (recomendado) ou PostgreSQL  
- Ferramentas sugeridas:
  - MySQL Workbench **ou**
  - PGAdmin

## 📂 Estrutura

```text
sql/
├─ 01_create_schema.sql        # Script de criação das tabelas
├─ 02_insert_dados.sql         # Script com comandos INSERT para povoar o banco
├─ 03_select_consultas.sql     # Script com consultas SELECT
└─ 04_update_delete.sql        # Script com comandos UPDATE e DELETE
```

## 🚀 Como executar (MySQL)

1. Criar o banco de dados:

```sql
CREATE DATABASE gt_personal_db;
USE gt_personal_db;
```

2. Executar o script de criação das tabelas:

```sql
SOURCE sql/01_create_schema.sql;
```

3. Inserir os dados de exemplo:

```sql
SOURCE sql/02_insert_dados.sql;
```

4. Rodar as consultas de teste:

```sql
SOURCE sql/03_select_consultas.sql;
```

5. Testar os comandos de UPDATE e DELETE:

```sql
SOURCE sql/04_update_delete.sql;
```

## ✅ Escopo da Avaliação

Este projeto atende aos requisitos:

1. Script SQL com **INSERT** nas tabelas principais.  
2. Script SQL com **SELECT** usando `WHERE`, `ORDER BY`, `LIMIT`, `JOIN`.  
3. Script SQL com **3 comandos de UPDATE** e **3 comandos de DELETE**, com condições.

---

## 👤 Autor

- **Aluno:** Augusto Cezar de Macedo Doso  
- Minimundo: **GT Personal Platform**  
