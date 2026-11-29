ALTER TABLE BIBLIOTECA
    ADD CONSTRAINT chk_biblioteca_nota
        CHECK (nota_avaliacao IS NULL OR nota_avaliacao BETWEEN 1 AND 5),
    ADD CONSTRAINT chk_biblioteca_preco
        CHECK (preco_pago >= 0),
    ADD CONSTRAINT chk_biblioteca_horas
        CHECK (horas_jogadas >= 0);

ALTER TABLE JOGO
    ADD CONSTRAINT chk_jogo_preco
        CHECK (preco_base >= 0);