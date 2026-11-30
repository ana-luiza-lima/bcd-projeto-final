-- Média e quantidade de avaliações de cada jogo.
CREATE VIEW vw_avaliacoes_jogos AS
SELECT
    j.id_jogo,
    j.titulo,
    ROUND(AVG(b.nota_avaliacao), 1) AS media_avaliacao,
    COUNT(b.nota_avaliacao) AS quantidade_avaliacoes
FROM JOGO AS j
LEFT JOIN BIBLIOTECA AS b ON b.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.titulo;

-- XP total de cada usuário, incluindo quem ainda não tem conquistas.
CREATE VIEW vw_xp_usuarios AS
SELECT
    u.id_usuario,
    u.nickname,
    COALESCE(SUM(c.pontos_xp), 0) AS xp_total
FROM USUARIO AS u
LEFT JOIN USUARIO_CONQUISTA AS uc ON uc.id_usuario = u.id_usuario
LEFT JOIN CONQUISTA AS c
    ON c.id_jogo = uc.id_jogo
   AND c.id_conquista = uc.id_conquista
GROUP BY u.id_usuario, u.nickname;