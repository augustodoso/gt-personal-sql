-- 02_insert_dados.sql
-- Popula as tabelas principais do minimundo GT Personal Platform

-- 1) ALUNO
INSERT INTO ALUNO (id_aluno, nome, data_nascimento, telefone, email, objetivo, observacoes, data_cadastro, status)
VALUES
(1, 'João Silva', '1995-03-10', '11999990001', 'joao.silva@example.com', 'Emagrecimento', 'Sedentário há 3 anos', '2025-01-10', 'ATIVO'),
(2, 'Maria Souza', '1988-07-22', '11999990002', 'maria.souza@example.com', 'Hipertrofia', 'Experiência prévia em musculação', '2025-01-15', 'ATIVO'),
(3, 'Carlos Lima', '1979-11-05', '11999990003', 'carlos.lima@example.com', 'Condicionamento geral', 'Relata dores lombares ocasionais', '2025-02-01', 'ATIVO');

-- 2) PERSONAL
INSERT INTO PERSONAL (id_personal, nome, cref, telefone, email)
VALUES
(1, 'Personal', 'CREF12345-G/SP', '11988880001', 'augusto.personal@example.com'),
(2, 'Personal Número Dois', 'CREF54321-G/SP', '11988880002', 'ana.ribeiro@example.com');

-- 3) EXERCICIO
INSERT INTO EXERCICIO (id_exercicio, nome, grupo_muscular, descricao, equipamento)
VALUES
(1, 'Agachamento Livre', 'Membros inferiores', 'Agachamento com barra', 'Barra olímpica'),
(2, 'Supino Reto', 'Peito', 'Supino em banco reto', 'Barra + anilhas'),
(3, 'Remada Curvada', 'Costas', 'Remada com barra', 'Barra'),
(4, 'Prancha Abdominal', 'Core', 'Isometria ventral', 'Tapete'),
(5, 'Leg Press', 'Membros inferiores', 'Empurrar plataforma com os pés', 'Máquina de leg press');

-- 4) PLANO_TREINO
INSERT INTO PLANO_TREINO (id_plano, id_aluno, id_personal, nome_plano, data_inicio, data_fim, objetivo_plano, ativo)
VALUES
(1, 1, 1, 'Emagrecimento Iniciante', '2025-02-10', NULL, 'Redução de gordura com foco em membros inferiores', TRUE),
(2, 2, 1, 'Hipertrofia Intermediária', '2025-02-15', NULL, 'Ganho de massa muscular global', TRUE),
(3, 3, 2, 'Condicionamento Geral', '2025-02-20', NULL, 'Melhora da resistência e condicionamento', TRUE);

-- 5) PLANO_TREINO_EXERCICIO
INSERT INTO PLANO_TREINO_EXERCICIO
(id_plano, id_exercicio, ordem, series, repeticoes, carga_prevista, intervalo_segundos, observacao)
VALUES
-- Plano 1 - João
(1, 1, 1, 3, 12, 40.00, 60, 'Executar com técnica perfeita'),
(1, 4, 2, 3, 30, NULL, 45, 'Manter alinhamento da coluna'),
(1, 5, 3, 3, 15, 80.00, 60, 'Carga moderada'),
-- Plano 2 - Maria
(2, 2, 1, 4, 8, 30.00, 90, 'Foco em carga alta'),
(2, 3, 2, 4, 10, 25.00, 75, 'Controle na fase excêntrica'),
(2, 4, 3, 3, 40, NULL, 45, 'Core ativo'),
-- Plano 3 - Carlos
(3, 5, 1, 3, 12, 60.00, 60, 'Cuidado com lombar'),
(3, 1, 2, 3, 10, 30.00, 60, 'Amplitude confortável');

-- 6) AVALIACAO_FISICA
INSERT INTO AVALIACAO_FISICA
(id_avaliacao, id_aluno, data_avaliacao, peso, altura, percentual_gordura,
 circunferencia_torax, circunferencia_cintura, circunferencia_quadril,
 circunferencia_braco, observacoes)
VALUES
(1, 1, '2025-02-10', 92.5, 1.75, 28.0, 105.0, 98.0, 104.0, 34.0, 'Início do acompanhamento'),
(2, 2, '2025-02-15', 68.0, 1.65, 22.0, 95.0, 78.0, 98.0, 30.0, 'Bom nível de condicionamento'),
(3, 3, '2025-02-20', 84.0, 1.78, 26.0, 100.0, 92.0, 102.0, 33.0, 'Relata dores lombares');

-- 7) PAGAMENTO
INSERT INTO PAGAMENTO
(id_pagamento, id_aluno, data_vencimento, data_pagamento, valor, status_pagamento, forma_pagamento)
VALUES
(1, 1, '2025-02-05', '2025-02-04', 250.00, 'PAGO', 'PIX'),
(2, 1, '2025-03-05', NULL, 250.00, 'PENDENTE', 'PIX'),
(3, 2, '2025-02-10', '2025-02-10', 300.00, 'PAGO', 'Cartão'),
(4, 3, '2025-02-15', NULL, 220.00, 'PENDENTE', 'Dinheiro');

-- 8) TREINO_REALIZADO
INSERT INTO TREINO_REALIZADO
(id_treino_realizado, id_plano, id_aluno, data_treino, percepcao_esforco, observacoes_gerais)
VALUES
(1, 1, 1, '2025-02-11', 7, 'Treino bem executado, cansaço moderado'),
(2, 1, 1, '2025-02-13', 8, 'Relatou cansaço nas pernas'),
(3, 2, 2, '2025-02-16', 9, 'Treino intenso, boa resposta'),
(4, 3, 3, '2025-02-21', 6, 'Primeiro treino, ritmo leve');

-- 9) TREINO_REALIZADO_EXERCICIO
INSERT INTO TREINO_REALIZADO_EXERCICIO
(id_treino_realizado, id_exercicio, ordem, series_realizadas, repeticoes_realizadas, carga_utilizada, observacao_execucao)
VALUES
(1, 1, 1, 3, 12, 40.00, 'Boa técnica'),
(1, 4, 2, 3, 30, NULL, 'Conseguiu manter a prancha'),
(2, 1, 1, 3, 12, 42.50, 'Aumentar carga na próxima semana'),
(3, 2, 1, 4, 8, 32.50, 'Carga alta, porém controlada'),
(4, 5, 1, 3, 12, 60.00, 'Sem dor lombar relatada');

-- 10) MENSAGEM
INSERT INTO MENSAGEM
(id_mensagem, id_aluno, id_personal, data_envio, tipo_remetente, conteudo)
VALUES
(1, 1, 1, '2025-02-10 09:30:00', 'ALUNO', 'Bom dia, posso treinar em jejum?'),
(2, 1, 1, '2025-02-10 09:45:00', 'PERSONAL', 'Bom dia! Pode, mas mantenha hidratação.'),
(3, 2, 1, '2025-02-15 08:00:00', 'ALUNO', 'Consegui fazer todas as séries do supino.'),
(4, 3, 2, '2025-02-21 19:10:00', 'ALUNO', 'Senti um leve desconforto na lombar hoje.'),
(5, 2, 1, '2025-02-18 07:50:00', 'PERSONAL', 'Excelente! Vamos aumentar a carga gradualmente.');
