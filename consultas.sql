-- Consultas da Álgebra Relacional

-- Jogos do usuário 'joao' com mais de 50 horas jogadas.
SELECT
    j.titulo,
    b.horas_jogadas,
    b.nota_avaliacao
FROM USUARIO AS u
JOIN BIBLIOTECA AS b
    ON b.id_usuario = u.id_usuario
JOIN JOGO AS j
    ON j.id_jogo = b.id_jogo
WHERE u.nickname = 'joao'
  AND b.horas_jogadas > 50;

-- Jogos base publicados pela Massive Monster com preço de até R$ 30,00.
SELECT
    j.titulo,
    j.preco_base
FROM EMPRESA AS e
JOIN JOGO AS j
    ON j.id_empresa = e.id_empresa
WHERE e.nome = 'Massive Monster'
  AND j.preco_base <= 30
  AND j.id_jogo_base IS NULL;

-- Usuários e compras cujo valor pago foi superior a R$ 100,00.
SELECT
    u.nickname,
    b.data_compra,
    b.preco_pago
FROM USUARIO AS u
JOIN BIBLIOTECA AS b
    ON b.id_usuario = u.id_usuario
WHERE b.preco_pago > 100;

-- Outra consultas

-- Listar jogos com empresa desenvolvedora e preço
SELECT j.titulo, e.nome AS empresa, j.preco_base
FROM JOGO AS j
JOIN EMPRESA AS e ON e.id_empresa = j.id_empresa
ORDER BY e.nome, j.titulo;

-- Listar os gêneros associados a cada jogo.
SELECT
    j.titulo,
    GROUP_CONCAT(g.nome ORDER BY g.nome SEPARATOR ', ') AS generos
FROM JOGO AS j
JOIN JOGO_GENERO AS jg ON jg.id_jogo = j.id_jogo
JOIN GENERO AS g ON g.id_genero = jg.id_genero
GROUP BY j.id_jogo, j.titulo
ORDER BY j.titulo;

-- Buscar jogos de RPG, ordenados por preço.
SELECT j.titulo, j.preco_base
FROM JOGO AS j
JOIN JOGO_GENERO AS jg ON jg.id_jogo = j.id_jogo
JOIN GENERO AS g ON g.id_genero = jg.id_genero
WHERE g.nome = 'RPG'
ORDER BY j.preco_base, j.titulo;

-- Listar cada DLC e o título de seu jogo base.
SELECT dlc.titulo AS dlc, base.titulo AS jogo_base
FROM JOGO AS dlc
JOIN JOGO AS base ON base.id_jogo = dlc.id_jogo_base
WHERE dlc.id_jogo_base IS NOT NULL;

-- Contar quantos jogos cada empresa desenvolveu.
SELECT 
    e.nome AS empresa, 
    COUNT(j.id_jogo) AS quantidade_jogos
FROM EMPRESA AS e
LEFT JOIN JOGO AS j ON j.id_empresa = e.id_empresa
GROUP BY e.id_empresa, e.nome
ORDER BY quantidade_jogos DESC, e.nome;

-- Mostrar empresas que desenvolveram pelo menos dois jogos.
SELECT 
    e.nome AS empresa, 
    COUNT(j.id_jogo) AS quantidade_jogos
FROM EMPRESA AS e
JOIN JOGO AS j ON j.id_empresa = e.id_empresa
GROUP BY e.nome
HAVING COUNT(j.id_jogo) >= 2
ORDER BY quantidade_jogos DESC, e.nome;

-- Contar quantos jogos há na biblioteca de cada usuário.
SELECT 
    u.nickname, 
    COUNT(b.id_jogo) AS jogos_na_biblioteca
FROM USUARIO AS u
LEFT JOIN BIBLIOTECA AS b ON b.id_usuario = u.id_usuario
GROUP BY u.nickname
ORDER BY jogos_na_biblioteca DESC, u.nickname;

-- Calcular quanto cada usuário gastou no total.
SELECT u.nickname, COALESCE(SUM(b.preco_pago), 0) AS total_gasto
FROM USUARIO AS u
LEFT JOIN BIBLIOTECA AS b ON b.id_usuario = u.id_usuario
GROUP BY u.nickname
ORDER BY total_gasto DESC, u.nickname;

-- Listar os jogos com mais usuários na biblioteca.
SELECT 
    j.titulo, 
    COUNT(DISTINCT b.id_usuario) AS quantidade_usuarios
FROM JOGO AS j
LEFT JOIN BIBLIOTECA AS b ON b.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
ORDER BY quantidade_usuarios DESC, j.titulo;

-- Calcular a média das avaliações e a quantidade por jogo.
SELECT
    j.titulo,
    ROUND(AVG(b.nota_avaliacao), 1) AS media_avaliacao,
    COUNT(b.nota_avaliacao) AS quantidade_avaliacoes
FROM JOGO AS j
LEFT JOIN BIBLIOTECA AS b ON b.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
ORDER BY media_avaliacao DESC, j.titulo;

-- Jogos com média acima de 4 e pelo menos duas avaliações.
SELECT
    j.titulo,
    ROUND(AVG(b.nota_avaliacao), 1) AS media_avaliacao,
    COUNT(b.nota_avaliacao) AS quantidade_avaliacoes
FROM JOGO AS j
JOIN BIBLIOTECA AS b ON b.id_jogo = j.id_jogo
WHERE b.nota_avaliacao IS NOT NULL
GROUP BY j.id_jogo, j.titulo
HAVING AVG(b.nota_avaliacao) > 4
   AND COUNT(b.nota_avaliacao) >= 2
ORDER BY media_avaliacao DESC;

-- Encontrar jogos sem nenhuma avaliação.
SELECT j.titulo
FROM JOGO AS j
LEFT JOIN BIBLIOTECA AS b ON b.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
HAVING COUNT(b.nota_avaliacao) = 0
ORDER BY j.titulo;

-- Somar as horas jogadas por jogo, do mais jogado ao menos jogado.
SELECT 
    j.titulo, 
    COALESCE(SUM(b.horas_jogadas), 0) AS total_horas
FROM JOGO AS j
LEFT JOIN BIBLIOTECA AS b ON b.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
ORDER BY total_horas DESC, j.titulo;

-- Listar usuários sem jogos na biblioteca.
SELECT u.nickname
FROM USUARIO AS u
LEFT JOIN BIBLIOTECA AS b ON b.id_usuario = u.id_usuario
WHERE b.id_usuario IS NULL
ORDER BY u.nickname;

-- Mostrar jogos com quatro ou mais conquistas cadastradas.
SELECT 
    j.titulo, 
    COUNT(c.id_conquista) AS quantidade_conquistas
FROM JOGO AS j
JOIN CONQUISTA AS c ON c.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo
HAVING COUNT(c.id_conquista) >= 4
ORDER BY quantidade_conquistas DESC, j.titulo;

-- Listar conquistas desbloqueadas por usuário, com jogo e pontos de XP.
SELECT
    u.nickname,
    j.titulo AS jogo,
    c.titulo AS conquista,
    c.pontos_xp,
    uc.data_desbloqueio
FROM USUARIO_CONQUISTA AS uc
JOIN USUARIO AS u ON u.id_usuario = uc.id_usuario
JOIN JOGO AS j ON j.id_jogo = uc.id_jogo
JOIN CONQUISTA AS c
    ON c.id_jogo = uc.id_jogo
   AND c.id_conquista = uc.id_conquista
ORDER BY u.nickname, j.titulo, c.titulo;

-- Calcular o XP total de cada usuário pelas conquistas desbloqueadas.
SELECT
    u.nickname,
    COALESCE(SUM(c.pontos_xp), 0) AS xp_total
FROM USUARIO AS u
LEFT JOIN USUARIO_CONQUISTA AS uc ON uc.id_usuario = u.id_usuario
LEFT JOIN CONQUISTA AS c
    ON c.id_jogo = uc.id_jogo
   AND c.id_conquista = uc.id_conquista
WHERE c.pontos_xp IS NOT NULL
GROUP BY u.id_usuario, u.nickname
ORDER BY xp_total DESC, u.nickname;

-- Jogos cujo título contém "Dead".
SELECT titulo, preco_base
FROM JOGO
WHERE titulo LIKE '%Dead%'
ORDER BY titulo;

-- Jogos dos gêneros RPG ou Aventura, com preço entre R$ 20 e R$ 60.
SELECT DISTINCT j.titulo, j.preco_base
FROM JOGO AS j
JOIN JOGO_GENERO AS jg ON jg.id_jogo = j.id_jogo
JOIN GENERO AS g ON g.id_genero = jg.id_genero
WHERE g.nome IN ('RPG', 'Aventura')
  AND j.preco_base BETWEEN 20 AND 60
ORDER BY j.preco_base, j.titulo;

-- Jogos que estão na biblioteca de analuizamdl.
SELECT titulo
FROM JOGO
WHERE id_jogo IN (
    SELECT b.id_jogo
    FROM BIBLIOTECA AS b
    JOIN USUARIO AS u ON u.id_usuario = b.id_usuario
    WHERE u.nickname = 'analuizamdl'
)
ORDER BY titulo;

-- Usuários que possuem ao menos uma conquista desbloqueada.
SELECT u.nickname
FROM USUARIO AS u
WHERE EXISTS (
    SELECT 1
    FROM USUARIO_CONQUISTA AS uc
    WHERE uc.id_usuario = u.id_usuario
)
ORDER BY u.nickname;

-- Jogos com preço acima da média do catálogo.
SELECT titulo, preco_base
FROM JOGO
WHERE preco_base > (
    SELECT AVG(preco_base)
    FROM JOGO
)
ORDER BY preco_base DESC;

-- Classifica jogos por preço e mostra o ano de lançamento.
SELECT
    UPPER(titulo) AS titulo_maiusculo,
    YEAR(data_lancamento) AS ano_lancamento,
    preco_base,
    CASE
        WHEN preco_base <= 30 THEN 'Menor que R$ 30'
        WHEN preco_base <= 100 THEN 'Menor que R$ 100'
        ELSE 'Acima de R$ 100'
    END AS faixa_preco
FROM JOGO
ORDER BY preco_base;

-- Gêneros dos jogos presentes na biblioteca do usuário analuizamdl, sem repetir.
SELECT DISTINCT g.nome AS genero
FROM USUARIO AS u
JOIN BIBLIOTECA AS b ON b.id_usuario = u.id_usuario
JOIN JOGO_GENERO AS jg ON jg.id_jogo = b.id_jogo
JOIN GENERO AS g ON g.id_genero = jg.id_genero
WHERE u.nickname = 'analuizamdl'
ORDER BY g.nome;