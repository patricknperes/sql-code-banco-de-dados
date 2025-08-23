--------------------------------------------------------

SELECT * FROM aluno;

SELECT codigo, nome, carga_horaria FROM disciplina;

SELECT nome, carga_horaria FROM disciplina 
WHERE carga_horaria > 60;

--------------------------------------------------------

-- Alunos com seus contatos
SELECT a.nome, a.matricula, c.tipo, c.valor
FROM aluno a
JOIN contato_aluno c ON a.matricula = c.matricula;

-- Professores com suas disciplinas
SELECT d.codigo, d.nome AS disciplina, d.carga_horaria, p.nome AS professor
FROM disciplina d
LEFT JOIN professor p ON d.professor_id = p.id;

-- Monitorias com informações da sala
SELECT mo.id, s.numero AS sala, s.capacidade, d.nome AS disciplina
FROM monitoria mo
JOIN sala s ON mo.numero_sala = s.numero
JOIN disciplina d ON mo.disciplina_codigo = d.codigo;

--------------------------------------------------------

-- Detalhes das monitorias
SELECT 
    mo.id AS monitoria_id,
    d.nome AS disciplina,
    p.nome AS professor,
    s.numero AS sala,
    a.nome AS monitor,
    mo.duracao,
    mo.status_monitoria
FROM monitoria mo
JOIN disciplina d ON mo.disciplina_codigo = d.codigo
LEFT JOIN professor p ON d.professor_id = p.id
JOIN sala s ON mo.numero_sala = s.numero
LEFT JOIN monitor m ON m.monitoria_id = mo.id
LEFT JOIN aluno a ON m.matricula = a.matricula;


-- Alunos inscritos em monitorias
SELECT 
    a.nome AS aluno,
    a.curso,
    d.nome AS disciplina,
    s.numero AS sala,
    mon.nome AS monitor
FROM inscricao i
JOIN aluno a ON i.matricula = a.matricula
JOIN monitoria mo ON i.monitoria_id = mo.id
JOIN disciplina d ON mo.disciplina_codigo = d.codigo
JOIN sala s ON mo.numero_sala = s.numero
LEFT JOIN monitor m ON m.monitoria_id = mo.id
LEFT JOIN aluno mon ON m.matricula = mon.matricula;

--------------------------------------------------------

-- Quantidade de alunos por curso
SELECT curso, COUNT(*) AS quantidade_alunos
FROM aluno
GROUP BY curso
ORDER BY quantidade_alunos DESC;

-- Média de avaliação por monitor
SELECT 
    a.nome AS monitor,
    AVG(av.nota) AS media_avaliacao,
    COUNT(av.id) AS total_avaliacoes
FROM monitor m
JOIN aluno a ON m.matricula = a.matricula
LEFT JOIN avaliacao av ON m.matricula = av.matricula_monitor
GROUP BY a.nome, m.matricula
HAVING COUNT(av.id) > 0
ORDER BY media_avaliacao DESC;

-- Quantidade de monitorias por disciplina
SELECT 
    d.nome AS disciplina,
    COUNT(mo.id) AS quantidade_monitorias,
    AVG(mo.duracao) AS duracao_media
FROM disciplina d
LEFT JOIN monitoria mo ON d.codigo = mo.disciplina_codigo
GROUP BY d.codigo, d.nome
ORDER BY quantidade_monitorias DESC;


--------------------------------------------------------

-- Alunos com suas presenças
SELECT 
    a.nome as aluno,
    a.matricula,
    a.curso,
    a.semestre,
    d.nome as disciplina,
    m.id as monitoria_id,
    COUNT(pr.id) as total_aulas,
    COUNT(CASE WHEN pr.status_presenca = 'P' THEN 1 END) as presencas,
    COUNT(CASE WHEN pr.status_presenca = 'F' THEN 1 END) as faltas,
    ROUND(
        (COUNT(CASE WHEN pr.status_presenca = 'P' THEN 1 END) * 100.0 / 
         NULLIF(COUNT(pr.id), 0)), 2
    ) as percentual_presenca
FROM aluno a
JOIN inscricao i ON a.matricula = i.matricula
JOIN monitoria m ON i.monitoria_id = m.id
JOIN disciplina d ON m.disciplina_codigo = d.codigo
LEFT JOIN presenca pr ON i.id = pr.inscricao_id
GROUP BY a.nome, a.matricula, a.curso, a.semestre, d.nome, m.id
ORDER BY a.nome, d.nome;