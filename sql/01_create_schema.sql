-- 01_create_schema.sql
-- Criação das tabelas do projeto GT Personal Platform (MySQL)

DROP TABLE IF EXISTS TREINO_REALIZADO_EXERCICIO;
DROP TABLE IF EXISTS TREINO_REALIZADO;
DROP TABLE IF EXISTS MENSAGEM;
DROP TABLE IF EXISTS PAGAMENTO;
DROP TABLE IF EXISTS AVALIACAO_FISICA;
DROP TABLE IF EXISTS PLANO_TREINO_EXERCICIO;
DROP TABLE IF EXISTS EXERCICIO;
DROP TABLE IF EXISTS PLANO_TREINO;
DROP TABLE IF EXISTS PERSONAL;
DROP TABLE IF EXISTS ALUNO;

CREATE TABLE ALUNO (
  id_aluno INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  data_nascimento DATE NULL,
  telefone VARCHAR(20) NULL,
  email VARCHAR(100) NULL,
  objetivo VARCHAR(200) NULL,
  observacoes TEXT NULL,
  data_cadastro DATE NOT NULL,
  status VARCHAR(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PERSONAL (
  id_personal INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  cref VARCHAR(20) NULL,
  telefone VARCHAR(20) NULL,
  email VARCHAR(100) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PLANO_TREINO (
  id_plano INT PRIMARY KEY,
  id_aluno INT NOT NULL,
  id_personal INT NOT NULL,
  nome_plano VARCHAR(100) NOT NULL,
  data_inicio DATE NULL,
  data_fim DATE NULL,
  objetivo_plano VARCHAR(255) NULL,
  ativo BOOLEAN NOT NULL,
  CONSTRAINT fk_plano_aluno
    FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
  CONSTRAINT fk_plano_personal
    FOREIGN KEY (id_personal) REFERENCES PERSONAL(id_personal)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE EXERCICIO (
  id_exercicio INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  grupo_muscular VARCHAR(50) NULL,
  descricao TEXT NULL,
  equipamento VARCHAR(100) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PLANO_TREINO_EXERCICIO (
  id_plano INT NOT NULL,
  id_exercicio INT NOT NULL,
  ordem INT NOT NULL,
  series INT NOT NULL,
  repeticoes INT NOT NULL,
  carga_prevista DECIMAL(5,2) NULL,
  intervalo_segundos INT NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_plano, id_exercicio, ordem),
  CONSTRAINT fk_pte_plano
    FOREIGN KEY (id_plano) REFERENCES PLANO_TREINO(id_plano),
  CONSTRAINT fk_pte_exercicio
    FOREIGN KEY (id_exercicio) REFERENCES EXERCICIO(id_exercicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE AVALIACAO_FISICA (
  id_avaliacao INT PRIMARY KEY,
  id_aluno INT NOT NULL,
  data_avaliacao DATE NOT NULL,
  peso DECIMAL(5,2) NULL,
  altura DECIMAL(4,2) NULL,
  percentual_gordura DECIMAL(5,2) NULL,
  circunferencia_torax DECIMAL(5,2) NULL,
  circunferencia_cintura DECIMAL(5,2) NULL,
  circunferencia_quadril DECIMAL(5,2) NULL,
  circunferencia_braco DECIMAL(5,2) NULL,
  observacoes TEXT NULL,
  CONSTRAINT fk_aval_aluno
    FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE PAGAMENTO (
  id_pagamento INT PRIMARY KEY,
  id_aluno INT NOT NULL,
  data_vencimento DATE NOT NULL,
  data_pagamento DATE NULL,
  valor DECIMAL(10,2) NOT NULL,
  status_pagamento VARCHAR(20) NOT NULL,
  forma_pagamento VARCHAR(30) NULL,
  CONSTRAINT fk_pag_aluno
    FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TREINO_REALIZADO (
  id_treino_realizado INT PRIMARY KEY,
  id_plano INT NOT NULL,
  id_aluno INT NOT NULL,
  data_treino DATE NOT NULL,
  percepcao_esforco INT NULL,
  observacoes_gerais TEXT NULL,
  CONSTRAINT fk_tr_plano
    FOREIGN KEY (id_plano) REFERENCES PLANO_TREINO(id_plano),
  CONSTRAINT fk_tr_aluno
    FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TREINO_REALIZADO_EXERCICIO (
  id_treino_realizado INT NOT NULL,
  id_exercicio INT NOT NULL,
  ordem INT NOT NULL,
  series_realizadas INT NULL,
  repeticoes_realizadas INT NULL,
  carga_utilizada DECIMAL(5,2) NULL,
  observacao_execucao TEXT NULL,
  PRIMARY KEY (id_treino_realizado, id_exercicio, ordem),
  CONSTRAINT fk_tre_tr
    FOREIGN KEY (id_treino_realizado) REFERENCES TREINO_REALIZADO(id_treino_realizado),
  CONSTRAINT fk_tre_ex
    FOREIGN KEY (id_exercicio) REFERENCES EXERCICIO(id_exercicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE MENSAGEM (
  id_mensagem INT PRIMARY KEY,
  id_aluno INT NOT NULL,
  id_personal INT NOT NULL,
  data_envio TIMESTAMP NOT NULL,
  tipo_remetente VARCHAR(10) NOT NULL,
  conteudo TEXT NOT NULL,
  CONSTRAINT fk_msg_aluno
    FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
  CONSTRAINT fk_msg_personal
    FOREIGN KEY (id_personal) REFERENCES PERSONAL(id_personal)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
