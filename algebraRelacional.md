## Jogos adquiridos pelo usuário 'joao' com mais de 50 horas jogadas

```
π JOGO.titulo, BIBLIOTECA.horas_jogadas, BIBLIOTECA.nota_avaliacao (
  σ USUARIO.nickname = 'joao' ∧ BIBLIOTECA.horas_jogadas > 50 (
    (USUARIO ⋈ USUARIO.id_usuario = BIBLIOTECA.id_usuario BIBLIOTECA)
    ⋈ BIBLIOTECA.id_jogo = JOGO.id_jogo JOGO
  )
)
```

## Jogos base (sem DLCs) publicados pela 'Massive Monster' com preço até R$ 30,00

```
π JOGO.titulo, JOGO.preco_base (
  σ EMPRESA.nome = 'Massive Monster' ∧ JOGO.preco_base ≤ 30 ∧ JOGO.id_jogo_base = null (
    EMPRESA ⋈ EMPRESA.id_empresa = JOGO.id_empresa JOGO
  )
)
```

## Quais são os nicknames dos usuários e as datas de compra em que o valor pago por um jogo foi superior a R$ 100,00?

```
π USUARIO.nickname, BIBLIOTECA.data_compra, BIBLIOTECA.preco_pago (
  σ BIBLIOTECA.preco_pago > 100 (
    USUARIO ⋈ USUARIO.id_usuario = BIBLIOTECA.id_usuario BIBLIOTECA
  )
)
```