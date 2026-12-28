# Principais medidas DAX

São mais de 160 medidas no modelo. A maior parte cuida de cores, textos e detalhes dos gráficos. Estas são as que respondem às duas perguntas do projeto.

[Voltar ao projeto](../README.md)

## A Bradesco está ganhando ou perdendo espaço?

**Prêmio Mercado** é o mesmo prêmio, ignorando o filtro de seguradora. Com isso a página pode ficar filtrada na Bradesco e ainda enxergar o mercado todo.

```dax
Prêmio Mercado =
CALCULATE ( [Prêmio Direto], REMOVEFILTERS ( dim_seguradora ) )
```

```dax
Participação de Mercado =
DIVIDE ( [Prêmio Direto], [Prêmio Mercado] )
```

**Prêmio Ano Anterior** compara os mesmos meses. Como 2026 vai até setembro, 2025 também é cortado em setembro.

```dax
Prêmio Ano Anterior =
VAR AnoAtual = MAX ( dim_data[ano] )
VAR MesCorte = MAX ( dim_data[mes] )
RETURN
    CALCULATE ( [Prêmio Direto], dim_data[ano] = AnoAtual - 1, dim_data[mes] <= MesCorte )
```

```dax
Crescimento % =
DIVIDE ( [Prêmio Direto] - [Prêmio Ano Anterior], [Prêmio Ano Anterior] )
```

**Posição Bradesco** ordena todas as seguradoras pelo prêmio. `05312` é o código da Bradesco Auto/RE na SUSEP.

```dax
Posição Bradesco =
RANKX ( ALL ( dim_seguradora[cod_seguradora] ), [Prêmio Direto], CALCULATE ( [Prêmio Direto], dim_seguradora[cod_seguradora] = "05312" ), DESC, Skip )
```

## O crescimento é saudável?

```dax
Sinistralidade =
DIVIDE ( [Sinistro Ocorrido], [Prêmio Ganho] )
```

**Combinado Simplificado** junta sinistro e despesa comercial. Não entram despesas administrativas nem impostos.

```dax
Combinado Simplificado =
DIVIDE ( [Sinistro Ocorrido] + [Despesa Comercial], [Prêmio Ganho] )
```

```dax
Combinado Mercado =
CALCULATE ( [Combinado Simplificado], REMOVEFILTERS ( dim_seguradora ) )
```

## E nos estados?

A base por estado tem o sinistro direto, diferente do sinistro ocorrido da base nacional. Por isso os dois percentuais não devem ser comparados.

```dax
P4 Sin Direta =
VAR a = [Ano Selecionado]
VAR p = [P4 Prêmio]
RETURN IF ( p > 0, DIVIDE ( CALCULATE ( SUM ( fato_uf[sinistro_direto] ), dim_data[ano] = a ), p ) )
```

## Como o seletor de ano funciona

`ano_sel` é uma tabela solta, sem ligação com o calendário. Os cartões leem o ano dela e os gráficos continuam mostrando a série inteira.

```dax
Ano Selecionado =
SELECTEDVALUE ( ano_sel[ano], CALCULATE ( MAX ( dim_data[ano] ), ALL ( dim_data ) ) )
```

```dax
KPI Participação =
VAR a = [Ano Selecionado]
RETURN CALCULATE ( [Participação de Mercado], dim_data[ano] = a )
```

## Texto que muda com os dados

A resposta "O que fazer primeiro?" da primeira página é uma medida. Ela pega o maior estado, compara o sinistro com o do mercado e escreve a frase.

```dax
KPI Texto Ação =
VAR top1 = TOPN ( 1, ALL ( dim_uf[uf] ), [P4 Prêmio] )
VAR uf = MAXX ( top1, dim_uf[uf] )
VAR s = MAXX ( top1, [P4 Sin Direta] )
VAR sm = MAXX ( top1, [P4 Sin Direta Mercado] )
RETURN IF ( ISBLANK ( uf ), "Sem dados.", IF ( s > sm, "Rever preço e risco em " & uf & ": sinistro de ", "Acompanhar " & uf & ": sinistro de " ) & FORMAT ( s, "0.0%", "pt-BR" ) & " (mercado " & FORMAT ( sm, "0.0%", "pt-BR" ) & ")." )
```
