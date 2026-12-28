# Medidas DAX

O modelo tem mais de 160 medidas, a maioria de cor, texto e detalhe de gráfico. Separei as que respondem às perguntas do projeto.

[Voltar ao projeto](../README.md)

## Mercado

Tiro o filtro de seguradora para enxergar o mercado inteiro.

```dax
Prêmio Mercado =
CALCULATE (
    [Prêmio Direto],
    REMOVEFILTERS ( dim_seguradora )
)
```

```dax
Participação de Mercado =
DIVIDE ( [Prêmio Direto], [Prêmio Mercado] )
```

Como 2026 vai até setembro, corto o ano anterior no mesmo mês.

```dax
Prêmio Ano Anterior =
VAR AnoAtual = MAX ( dim_data[ano] )
VAR MesCorte = MAX ( dim_data[mes] )
RETURN
    CALCULATE (
        [Prêmio Direto],
        dim_data[ano] = AnoAtual - 1,
        dim_data[mes] <= MesCorte
    )
```

```dax
Crescimento % =
DIVIDE (
    [Prêmio Direto] - [Prêmio Ano Anterior],
    [Prêmio Ano Anterior]
)
```

`05312` é o código da Bradesco Auto/RE na SUSEP.

```dax
Posição Bradesco =
RANKX (
    ALL ( dim_seguradora[cod_seguradora] ),
    [Prêmio Direto],
    CALCULATE (
        [Prêmio Direto],
        dim_seguradora[cod_seguradora] = "05312"
    ),
    DESC,
    Skip
)
```

## Resultado

```dax
Sinistralidade =
DIVIDE ( [Sinistro Ocorrido], [Prêmio Ganho] )
```

Sinistro mais despesa comercial. Não é lucro, porque faltam despesas administrativas e impostos.

```dax
Combinado Simplificado =
DIVIDE (
    [Sinistro Ocorrido] + [Despesa Comercial],
    [Prêmio Ganho]
)
```

```dax
Combinado Mercado =
CALCULATE (
    [Combinado Simplificado],
    REMOVEFILTERS ( dim_seguradora )
)
```

## Estados

Aqui o sinistro é o direto, então não dá para comparar com o número nacional.

```dax
P4 Sin Direta =
VAR a = [Ano Selecionado]
VAR p = [P4 Prêmio]
RETURN
    IF (
        p > 0,
        DIVIDE (
            CALCULATE (
                SUM ( fato_uf[sinistro_direto] ),
                dim_data[ano] = a
            ),
            p
        )
    )
```

## Seletor de ano

A tabela `ano_sel` não se liga ao calendário. Assim o cartão muda de ano e o gráfico continua com a série toda.

```dax
Ano Selecionado =
SELECTEDVALUE (
    ano_sel[ano],
    CALCULATE ( MAX ( dim_data[ano] ), ALL ( dim_data ) )
)
```

```dax
KPI Participação =
VAR a = [Ano Selecionado]
RETURN
    CALCULATE (
        [Participação de Mercado],
        dim_data[ano] = a
    )
```

## Frase da primeira página

Pega o maior estado, compara o sinistro dele com o do mercado e monta a resposta.

```dax
KPI Texto Ação =
VAR top1 = TOPN ( 1, ALL ( dim_uf[uf] ), [P4 Prêmio] )
VAR uf = MAXX ( top1, dim_uf[uf] )
VAR s = MAXX ( top1, [P4 Sin Direta] )
VAR sm = MAXX ( top1, [P4 Sin Direta Mercado] )
RETURN
    IF (
        ISBLANK ( uf ),
        "Sem dados.",
        IF (
            s > sm,
            "Rever preço e risco em " & uf & ": sinistro de ",
            "Acompanhar " & uf & ": sinistro de "
        )
            & FORMAT ( s, "0.0%", "pt-BR" )
            & " (mercado "
            & FORMAT ( sm, "0.0%", "pt-BR" )
            & ")."
    )
```
