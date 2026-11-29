CREATE TABLE USUARIO (
    id_usuario INT UNSIGNED NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    saldo_carteira DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (id_usuario),
    CONSTRAINT uq_usuario_nickname UNIQUE (nickname),
    CONSTRAINT uq_usuario_email UNIQUE (email),
    CONSTRAINT chk_usuario_saldo CHECK (saldo_carteira >= 0)
);

CREATE TABLE EMPRESA (
    id_empresa INT UNSIGNED NOT NULL,
    nome VARCHAR(150) NOT NULL,
    PRIMARY KEY (id_empresa),
    CONSTRAINT uq_empresa_nome UNIQUE (nome)
);

CREATE TABLE JOGO (
    id_jogo INT UNSIGNED NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    data_lancamento DATE NOT NULL,
    preco_base DECIMAL(10, 2) NOT NULL,
    id_empresa INT UNSIGNED NOT NULL,
    id_jogo_base INT UNSIGNED NULL,
    PRIMARY KEY (id_jogo),
    CONSTRAINT fk_jogo_empresa
        FOREIGN KEY (id_empresa) REFERENCES EMPRESA (id_empresa),
    CONSTRAINT fk_jogo_base
        FOREIGN KEY (id_jogo_base) REFERENCES JOGO (id_jogo)
);

CREATE TABLE GENERO (
    id_genero INT UNSIGNED NOT NULL,
    nome VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_genero),
    CONSTRAINT uq_genero_nome UNIQUE (nome)
);

CREATE TABLE JOGO_GENERO (
    id_jogo INT UNSIGNED NOT NULL,
    id_genero INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_jogo, id_genero),
    CONSTRAINT fk_jogo_genero_jogo
        FOREIGN KEY (id_jogo) REFERENCES JOGO (id_jogo),
    CONSTRAINT fk_jogo_genero_genero
        FOREIGN KEY (id_genero) REFERENCES GENERO (id_genero)
);

CREATE TABLE CONQUISTA (
    id_jogo INT UNSIGNED NOT NULL,
    id_conquista INT UNSIGNED NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    pontos_xp INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_jogo, id_conquista),
    CONSTRAINT fk_conquista_jogo
        FOREIGN KEY (id_jogo) REFERENCES JOGO (id_jogo)
        ON DELETE CASCADE
);

CREATE TABLE BIBLIOTECA (
    id_usuario INT UNSIGNED NOT NULL,
    id_jogo INT UNSIGNED NOT NULL,
    data_compra DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    preco_pago DECIMAL(10, 2) NOT NULL,
    horas_jogadas DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    nota_avaliacao TINYINT UNSIGNED NULL,
    PRIMARY KEY (id_usuario, id_jogo),
    CONSTRAINT fk_biblioteca_usuario
        FOREIGN KEY (id_usuario) REFERENCES USUARIO (id_usuario),
    CONSTRAINT fk_biblioteca_jogo
        FOREIGN KEY (id_jogo) REFERENCES JOGO (id_jogo)
);

CREATE TABLE USUARIO_CONQUISTA (
    id_usuario INT UNSIGNED NOT NULL,
    id_jogo INT UNSIGNED NOT NULL,
    id_conquista INT UNSIGNED NOT NULL,
    data_desbloqueio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_usuario, id_jogo, id_conquista),
    CONSTRAINT fk_usuario_conquista_biblioteca
        FOREIGN KEY (id_usuario, id_jogo)
        REFERENCES BIBLIOTECA (id_usuario, id_jogo)
        ON DELETE CASCADE,
    CONSTRAINT fk_usuario_conquista_conquista
        FOREIGN KEY (id_jogo, id_conquista)
        REFERENCES CONQUISTA (id_jogo, id_conquista)
        ON DELETE CASCADE
);
