<div align="center">

# Bradesco Auto/RE no seguro auto

Dashboard em Power BI com dados públicos da SUSEP, de janeiro de 2019 a setembro de 2026

### [Abrir o dashboard interativo](https://app.powerbi.com/view?r=eyJrIjoiYjgxNTI1ZmItZjVkOC00MzkzLWEyY2EtNDUyMjM5Y2NkMzA1IiwidCI6IjY1OWNlMmI4LTA3MTQtNDE5OC04YzM4LWRjOWI2MGFhYmI1NyJ9)

![SQL Server](https://img.shields.io/badge/SQL%20Server-dados-D91E3A)
![Power BI](https://img.shields.io/badge/Power%20BI-dashboard-D91E3A)

<img src="imagens/pagina1-resumo.png" alt="Página de resumo do dashboard">

</div>

## <img src="imagens/icones/pergunta.svg" width="26" align="top" alt=""> Pergunta de negócio

> **A Bradesco está ganhando ou perdendo espaço no seguro auto? E o crescimento dela é saudável?**

Demanda de um gestor fictício (cenário de treino).

## <img src="imagens/icones/resposta.svg" width="26" align="top" alt=""> Resposta geral (2019 a 2026)

**Cresceu e sempre foi mais eficiente que o mercado, mas perde espaço desde 2024.**

- A fatia do mercado subiu de 11,41% (2019) até o pico de 12,47% (2023) e caiu para 11,20% (2026).
- O combinado ficou **melhor que o do mercado em todos os 8 anos**.
- O prêmio anual passou de R$ 4,12B (2019) para R$ 6,93B (2025).
- No ranking, saiu de 2º lugar (2019 e 2020) para 4º (2024 a 2026).

**Combinado** = quanto do prêmio vai para sinistros e despesas de venda. Quanto menor, melhor.

## <img src="imagens/icones/anos.svg" width="26" align="top" alt=""> Cada ano tem a sua resposta

No painel, você escolhe o ano e **os números, os gráficos e os textos mudam junto**. Este é o resumo de cada um.

**Fatia** é o quanto a Bradesco tem de todo o seguro auto vendido no país.

| Ano | Fatia e posição | O que aconteceu |
|---|---|---|
| 2019 | 11,41% · 2º | Ponto de partida da análise |
| 2020 | 11,11% · 2º | O mercado vendeu menos, e a Bradesco caiu ainda mais |
| 2021 | 11,76% · 3º | Vendeu mais que o mercado e recuperou espaço |
| 2022 | 12,38% · 4º | Maior salto de vendas, mas também o custo mais alto até então |
| 2023 | **12,47%** · 3º | **Melhor ano:** maior fatia e menor custo |
| 2024 | 11,86% · 4º | Vendeu menos, enquanto o mercado cresceu |
| 2025 | 11,25% · 4º | Voltou a crescer, mas devagar |
| 2026* | 11,20% · 4º | Vende mais que em 2025, mas abaixo do ritmo do mercado |

<sub>* 2026 vai de janeiro a setembro e é comparado com os mesmos meses de 2025.</sub>

## <img src="imagens/icones/descoberta.svg" width="26" align="top" alt=""> Descobertas

### Pontos que merecem atenção

> **1. Vender mais não significa ganhar espaço**<br>
> Em 2026, as vendas subiram de R$ 5,14B para R$ 5,37B, mas a fatia caiu, porque o mercado cresceu mais. Por isso, vale acompanhar a fatia, e não só o total vendido.

> **2. O custo é a força da Bradesco, mas está subindo**<br>
> De cada R$ 100 ganhos, ela gastava R$ 72,00 com sinistros e comissões em 2023 e gasta R$ 77,50 em 2026. Ainda é melhor que o mercado (R$ 83,30), mas pede acompanhamento mensal para a vantagem não diminuir.

> **3. São Paulo pede cuidado antes de crescer**<br>
> O estado é 28,7% das vendas. De cada R$ 100 ganhos lá, R$ 73,40 vão para sinistros, contra R$ 64,30 no mercado. É importante revisar preço e risco antes de buscar mais vendas no estado.

### Precisa de um olhar mais fundo

| Descoberta | O que investigar |
|---|---|
| De 2023 a 2025, as vendas caíram no Paraná (-10%) e em Mato Grosso (-18%) | Preço, corretores e concorrentes nesses dois estados |
| No mesmo período, São Paulo e Minas Gerais cresceram só 2%, contra 9% e 16% do mercado | Por que o mercado avançou e a Bradesco quase não |
| A despesa com comissões passou de R$ 14,90 para R$ 17,80 a cada R$ 100 ganhos (2023 a 2026) | Se o gasto maior está trazendo vendas |
| Só 7 de 22 estados ganharam fatia em 2026 | O que esses 7 fizeram de diferente |

> Os dados mostram **o que** aconteceu e **onde**. O **porquê** precisa de informações que a base não tem, como preço e quantidade de apólices.

## <img src="imagens/icones/caminho.svg" width="26" align="top" alt=""> Do dado ao resultado

```mermaid
flowchart LR
    A[1. Arquivos da SUSEP] --> B[2. SQL Server<br>limpa e organiza]
    B --> C[3. Power BI<br>modelo e cálculos]
    C --> D[4. Dashboard<br>4 páginas]
```

1. **Coleta:** arquivos CSV da base SES, da SUSEP.
2. **Tratamento:** dados limpos no SQL Server, com os totais por ano conferidos.
3. **Modelo:** 4 tabelas de apoio, 2 de valores e 162 medidas DAX.
4. **Painel:** uma análise diferente para cada ano escolhido.

## <img src="imagens/icones/modelo.svg" width="26" align="top" alt=""> Modelo e relacionamentos

Modelo em estrela: as dimensões filtram as duas tabelas de valores.

<img src="imagens/modelo-relacionamentos.png" alt="Relacionamentos do modelo no Power BI" width="720">

## <img src="imagens/icones/paginas.svg" width="26" align="top" alt=""> As 4 páginas

| | |
|---|---|
| <img src="imagens/pagina1-resumo.png"><br>**[1. Resumo](docs/pagina-1-resumo.md)**<br>A resposta em uma tela | <img src="imagens/pagina2-mercado.png"><br>**[2. Mercado](docs/pagina-2-mercado.md)**<br>Posição e concorrentes |
| <img src="imagens/pagina3-saude.png"><br>**[3. Crescimento saudável](docs/pagina-3-saude.md)**<br>Sinistros, despesas e combinado | <img src="imagens/pagina4-estados.png"><br>**[4. Estados](docs/pagina-4-estados.md)**<br>Onde ganha e onde perde |

## <img src="imagens/icones/contexto.svg" width="26" align="top" alt=""> Para ler os números

- O mercado aqui é o de seguro de automóvel, **sem DPVAT**.
- O combinado não inclui despesas administrativas nem impostos.
- Em 2019 e 2020, a Allianz aparece dividida em duas empresas, o que afeta o ranking.
- Em estados pequenos, o sinistro do mercado pode ter valores muito fora do normal.
- **K, M e B** significam mil, milhão e bilhão.

**SQL:** [dim_uf e views para o Power BI](sql/dim_uf_e_views.sql)

---

<div align="center">

**Autor: Thompson**

<sub>Projeto de estudo, sem vínculo com a Bradesco ou a SUSEP. Bandeiras: Wikimedia Commons. Feito com apoio de IA.</sub>

</div>
