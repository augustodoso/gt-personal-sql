-- 03_select_consultas.sql
-- Consultas de exemplo usando SELECT, WHERE, ORDER BY, LIMIT, JOIN etc.

-- 1) Listar alunos com seus planos de treino e o personal responsável
SELECT
    a.id_aluno,
    a.nome AS nome_aluno,
    pT.id_plano,
    pT.nome_plano,
    per.nome AS nome_personal
FROM PLANO_TREINO pT
JOIN ALUNO a       ON a.id_aluno = pT.id_aluno
JOIN PERSONAL per  ON per.id_personal = pT.id_personal
ORDER BY a.nome, pT.nome_plano;

-- 2) Consultar pagamentos pendentes, ordenando pelos vencimentos mais antigos
SELECT
    pg.id_pagamento,
    a.nome AS nome_aluno,
    pg.data_vencimento,
    pg.valor,
    pg.status_pagamento
FROM PAGAMENTO pg
JOIN ALUNO a ON a.id_aluno = pg.id_aluno
WHERE pg.status_pagamento = 'PENDENTE'
ORDER BY pg.data_vencimento ASC;

-- 3) Buscar treinos realizados de um aluno específico (ex.: João Silva), com esforço e data
SELECT
    a.nome AS nome_aluno,
    tr.id_treino_realizado,
    tr.data_treino,
    tr.percepcao_esforco,
    tr.observacoes_gerais
FROM TREINO_REALIZADO tr
JOIN ALUNO a ON a.id_aluno = tr.id_aluno
WHERE a.nome = 'João Silva'
ORDER BY tr.data_treino DESC;

-- 4) Listar os exercícios executados em um treino específico com detalhes de execução
SELECT
    tr.id_treino_realizado,
    tr.data_treino,
    ex.nome AS nome_exercicio,
    tre.series_realizadas,
    tre.repeticoes_realizadas,
    tre.carga_utilizada
FROM TREINO_REALIZADO_EXERCICIO tre
JOIN TREINO_REALIZADO tr ON tr.id_treino_realizado = tre.id_treino_realizado
JOIN EXERCICIO ex        ON ex.id_exercicio = tre.id_exercicio
WHERE tr.id_treino_realizado = 1
ORDER BY tre.ordem;

-- 5) Top 3 alunos com maior número de treinos realizados
SELECT
    a.id_aluno,
    a.nome,
    COUNT(tr.id_treino_realizado) AS total_treinos
FROM ALUNO a
LEFT JOIN TREINO_REALIZADO tr ON tr.id_aluno = a.id_aluno
GROUP BY a.id_aluno, a.nome
ORDER BY total_treinos DESC
LIMIT 3;
