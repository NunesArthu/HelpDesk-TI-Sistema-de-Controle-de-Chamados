
USE controle_chamado;

-- 1. Listar todos os chamados
SELECT * FROM chamados;

-- 2. Consultar chamados abertos
SELECT * FROM chamados
WHERE status = 'Aberto';

-- 3. Consultar chamados de prioridade alta
SELECT * FROM chamados
WHERE prioridade = 'Alta';

-- 4. Consultar chamados com os nomes dos usuarios e tecnicos
SELECT
    c.id_chamado,
    u.nome AS usuario,
    t.nome AS tecnico,
    c.descricao,
    c.prioridade,
    c.status
FROM chamados c
JOIN usuarios u
    ON c.id_usuario = u.id_usuario
LEFT JOIN tecnicos t
    ON c.id_tecnico = t.id_tecnico;

-- 5. Contar quantos chamados existem por status
SELECT status, COUNT(*) AS total_chamados FROM chamados
GROUP BY status;

-- 6. Atualizar o status de um chamado
UPDATE chamados
SET status = 'Concluido'
WHERE id_chamado = 21;
