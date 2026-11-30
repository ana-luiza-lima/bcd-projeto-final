INSERT INTO EMPRESA (id_empresa, nome)
VALUES 
(1, 'Estudio Exemplo'), 
(2, 'Massive Monster'), 
(3, 'Motion Twin'), 
(4, 'Hazelight Studios'), 
(5, 'Sabotage Studio'),
(6, 'ConcernedApe'),
(7, 'Larian Studios'),
(8, 'Team Cherry'),
(9, 'Dead Mage'),
(10, 'Bird Bath Games'),
(11, 'Thunder Lotus Games'),
(12, 'Snoozy Kazoo'),
(13, 'Re-Logic'),
(14, 'Another Try'),
(15, 'Supergiant Games');


INSERT INTO GENERO (id_genero, nome)
VALUES 
(1, 'Aventura'), 
(2, 'RPG'), 
(3, 'Indie'), 
(4, 'Roguelike'), 
(5, 'Cozy'), 
(6, 'Simulacao'),
(7, 'Metroidvania'),
(8, 'Plataforma'),
(9, 'Puzzle'),
(10, 'Ação'),
(11, 'Estratégia'),
(12, 'Terror'),
(13, 'Multiplayer'),
(14, 'Esporte'),
(15, 'Sandbox');

INSERT INTO USUARIO (id_usuario, nickname, email, senha_hash)
VALUES 
(1, 'usuario_exemplo', 'usuario@exemplo.com', 'hash_senha_exemplo'),
(2, 'analuizamdl', 'analuizamdl@exemplo.com', 'hash_senha_exemplo'),
(3, 'andradeVih', 'andradeVih@exemplo.com', 'hash_senha_exemplo'),
(4, 'gabrieleBueno', 'gabrieleBueno@exemplo.com', 'hash_senha_exemplo'),
(5, 'vitoria', 'vitoria@exemplo.com', 'hash_senha_exemplo'),
(6, 'pedro', 'pedro@exemplo.com', 'hash_senha_exemplo'),
(7, 'maria', 'maria@exemplo.com', 'hash_senha_exemplo'),
(8, 'joao', 'joao@exemplo.com', 'hash_senha_exemplo'),
(9, 'lucas', 'lucas@exemplo.com', 'hash_senha_exemplo'),
(10, 'anaClara', 'anaClara@exemplo.com', 'hash_senha_exemplo'),
(11, 'melhorJogador123', 'melhorJogador123@exemplo.com', 'hash_senha_exemplo'),
(12, 'TheLamb', 'TheLamb@exemplo.com', 'hash_senha_exemplo'),
(13, 'Ratau', 'ratau@exemplo.com', 'hash_senha_exemplo'),
(14, 'abigail', 'abigail@exemplo.com', 'hash_senha_exemplo'),
(15, 'astarion', 'astarion@exemplo.com', 'hash_senha_exemplo'),
(16, 'turnipBoy', 'turnipBoy@exemplo.com', 'hash_senha_exemplo'),
(17, 'stella', 'stella@exemplo.com', 'hash_senha_exemplo'),
(18, 'oDecapitado', 'odecapitado@exemplo.com', 'hash_senha_exemplo');

--

INSERT INTO JOGO (id_jogo, titulo, data_lancamento, preco_base, id_empresa)
VALUES 
(1, 'Projeto Demonstracao', '2025-01-01', 39.90, 1),
(2, 'Cult of the Lamb', '2025-02-01', 29.90, 2),
(3, 'Dead Cells', '2025-03-01', 49.90, 3),
(4, 'It Takes Two', '2025-04-01', 59.90, 4),
(5, 'Sea of Stars', '2025-05-01', 39.90, 5),
(6, 'Stardew Valley', '2025-06-01', 34.90, 6),
(7, 'Baldur''s Gate 3', '2025-07-01', 359.90, 7),
(8, 'The Messenger', '2024-08-01', 29.90, 5),
(9, 'Hollow Knight', '2024-09-01', 39.90, 8),
(10, 'Children of Morta', '2023-09-06', 49.90, 9),
(11, 'Hades', '2023-10-01', 159.90, 15),
(12, 'Atomicrops', '2023-11-01', 39.90, 10),
(13, 'Spiritfarer', '2023-12-01', 49.90, 11),
(14, 'Turnip Boy Commits Tax Evasion', '2024-01-01', 19.90, 12),
(15, 'Terraria', '2024-02-01', 29.90, 13),
(16, 'Hollow Knight: Silksong', '2024-03-01', 49.90, 8),
(17, 'Dead Cells: The Bad Seed', '2024-04-01', 49.90, 3);


--

INSERT INTO JOGO_GENERO (id_jogo, id_genero)
VALUES 
(1, 1), (1, 2),
(2, 1), (2, 3), (2, 4), (2, 6), (2, 10),
(3, 3), (3, 4), (3, 7), (3, 8), (3, 10),
(4, 1), (4, 8), (4, 9), (4, 13),
(5, 1), (5, 2), (5, 3),
(6, 2), (6, 3), (6, 5), (6, 6), (6, 13),
(7, 1), (7, 2), (7, 11), (7, 13),
(8, 1), (8, 3), (8, 7), (8, 8), (8, 10),
(9, 1), (9, 3), (9, 7), (9, 8), (9, 10),
(10, 1), (10, 2), (10, 3), (10, 4), (10, 10), (10, 13),
(11, 1), (11, 2), (11, 3), (11, 4), (11, 10),
(12, 3), (12, 4), (12, 6), (12, 10), (12, 11),
(13, 1), (13, 3), (13, 5), (13, 6),
(14, 1), (14, 3), (14, 9), (14, 10),
(15, 1), (15, 2), (15, 3), (15, 8), (15, 10), (15, 13), (15, 15),
(16, 1), (16, 3), (16, 7), (16, 8), (16, 10),
(17, 3), (17, 4), (17, 7), (17, 8), (17, 10);

INSERT INTO CONQUISTA (id_jogo, id_conquista, titulo, pontos_xp)
VALUES
    (1, 1, 'Primeiros Passos', 10),
    (1, 2, 'Explorador', 25),
(2, 1, 'Primeiro Discípulo', 10),
(2, 2, 'Sermão ao Amanhecer', 15),
(2, 3, 'Templo Erguido', 20),
(2, 4, 'Ritual Realizado', 25),
(2, 5, 'Comunidade Próspera', 30),
(3, 1, 'Saída da Cela', 10),
(3, 2, 'Exploração Letal', 15),
(3, 3, 'Guardião Derrotado', 25),
(3, 4, 'Sobrevivência Improvável', 35),
(11, 1, 'Primeira Fuga', 10),
(11, 2, 'Armas do Submundo', 15),
(11, 3, 'Encontro no Elísio', 25),
(11, 4, 'Retorno ao Olimpo', 35);


INSERT INTO BIBLIOTECA
(id_usuario, id_jogo, preco_pago, horas_jogadas, nota_avaliacao)
VALUES
(1, 1, 39.90, 0.00, 5),
(1, 2, 29.90, 120.50, 5),
(2, 1, 39.90, 2.50, 4),
(2, 2, 29.90, 40.00, 5),
(2, 3, 49.90, 84.00, 5),
(2, 4, 59.90, 12.00, 5),
(2, 5, 39.90, 3.20, 1),
(2, 7, 359.90, 76.00, 5),
(2, 8, 29.90, 1.50, 3),
(2, 9, 39.90, 25.00, 5),
(2, 10, 49.90, 6.00, 2),
(2, 11, 159.90, 19.50, 5),
(2, 12, 39.90, 0.00, NULL),
(2, 13, 49.90, 8.00, 4),
(2, 14, 19.90, 1.00, 4),
(2, 15, 29.90, 14.20, 4),
(2, 16, 49.90, 0.00, NULL),
(2, 17, 49.90, 0.00, NULL),
(3, 4, 59.90, 23.50, 5),
(4, 5, 39.90, 42.00, 4),
(5, 6, 34.90, 211.00, 3),
(6, 7, 359.90, 85.00, 5),
(7, 8, 29.90, 10.50, 4),
(8, 9, 39.90, 90.00, 5),
(9, 10, 49.90, 53.00, 4),
(10, 11, 159.90, 63.00, 5),
(11, 12, 39.90, 32.00, 1),
(12, 2, 29.90, 66.50, 5),
(12, 3, 49.90, 30.00, 4),
(12, 11, 159.90, 16.00, 5),
(13, 13, 49.90, 112.00, 5),
(14, 14, 19.90, 8.00, 2),
(15, 15, 29.90, 130.00, 5),
(16, 16, 49.90, 0.00, NULL),
(17, 17, 49.90, 0.00, NULL),
(18, 3, 49.90, 12.50, 4),
(2, 6, 34.90, 60.00, 4);

INSERT INTO USUARIO_CONQUISTA (id_usuario, id_jogo, id_conquista)
VALUES
(12, 2, 1),
(12, 2, 2),
(12, 2, 3),
(12, 2, 4),
(12, 2, 5),
(2, 3, 1),
(2, 3, 2),
(2, 3, 3),
(2, 3, 4),
(2, 2, 1),
(2, 2, 3),
(2, 11, 2),
(2, 11, 4),
(10, 11, 1),
(10, 11, 2),
(10, 11, 3),
(10, 11, 4);


-- UPDATE

UPDATE JOGO
SET id_jogo_base = 3
WHERE id_jogo = 17;

UPDATE JOGO
SET id_jogo_base = 9
WHERE id_jogo = 16;

UPDATE BIBLIOTECA
SET nota_avaliacao = 4
WHERE id_usuario = 2 AND id_jogo = 2;

UPDATE BIBLIOTECA
SET nota_avaliacao = 3
WHERE id_usuario = 2 AND id_jogo = 3;

UPDATE BIBLIOTECA
SET nota_avaliacao = 4
WHERE id_usuario = 2 AND id_jogo = 11;

UPDATE USUARIO
SET saldo_carteira = 260.00
WHERE nickname = 'analuizamdl';

UPDATE USUARIO
SET saldo_carteira = 130.00
WHERE nickname = 'andradeVih';

-- DELETE

DELETE FROM BIBLIOTECA
WHERE id_usuario = 18 AND id_jogo = 3;

