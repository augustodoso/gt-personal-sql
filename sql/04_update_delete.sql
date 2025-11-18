-- 04_update_delete.sql
-- Exemplos de UPDATE e DELETE com condições

----------------------------
-- 3 COMANDOS DE UPDATE
----------------------------

-- 1) Atualizar objetivo do aluno João Silva
UPDATE ALUNO
SET objetivo = 'Emagrecimento e melhora do condicionamento'
WHERE id_aluno = 1;

-- 2) Marcar como PAGO um pagamento pendente do aluno 1
UPDATE PAGAMENTO
SET status_pagamento = 'PAGO',
    data_pagamento   = CURRENT_DATE
WHERE id_pagamento = 2
  AND status_pagamento = 'PENDENTE';

-- 3) Ajustar a carga prevista de um exercício em um plano de treino
UPDATE PLANO_TREINO_EXERCICIO
SET carga_prevista = 45.00
WHERE id_plano = 1
  AND id_exercicio = 1
  AND ordem = 1;

----------------------------
-- 3 COMANDOS DE DELETE
----------------------------

-- 1) Excluir registros de execução de um treino específico
DELETE FROM TREINO_REALIZADO_EXERCICIO
WHERE id_treino_realizado = 4;

-- 2) Excluir um treino realizado (após excluir seus exercícios)
DELETE FROM TREINO_REALIZADO
WHERE id_treino_realizado = 4;

-- 3) Excluir mensagens antigas de um aluno (ex.: limpar histórico do aluno 3)
DELETE FROM MENSAGEM
WHERE id_aluno = 3
  AND data_envio < '2025-02-22 00:00:00';
