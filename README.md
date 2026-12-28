<div align="center">

# Bradesco Auto/RE no seguro auto

A empresa está ganhando ou perdendo espaço? E o crescimento é saudável?

**Resposta:** perde espaço desde 2024. O crescimento ainda é saudável, mas está piorando, e o primeiro lugar a olhar é São Paulo.

**[Abrir o dashboard interativo](https://app.powerbi.com/view?r=eyJrIjoiYjgxNTI1ZmItZjVkOC00MzkzLWEyY2EtNDUyMjM5Y2NkMzA1IiwidCI6IjY1OWNlMmI4LTA3MTQtNDE5OC04YzM4LWRjOWI2MGFhYmI1NyJ9)**

<details>
<summary><h3>Ver as quatro páginas (clique para abrir)</h3></summary>
<br>

Os valores de 2026 vão de janeiro a setembro.

**Resumo.** A resposta em uma tela: perde espaço, mas o custo ainda é melhor que o do mercado.

<img src="imagens/pagina1-resumo.png" alt="Resumo">

**Mercado.** A Bradesco é a 4ª, com 11,2%, atrás de Porto Seguro, Allianz e Tokio Marine.

<img src="imagens/pagina2-mercado.png" alt="Mercado">

**Crescimento saudável.** O combinado segue melhor que o do mercado, mas piora desde 2023.

<img src="imagens/pagina3-saude.png" alt="Crescimento saudável">

**Estados.** São Paulo pede atenção: 28,7% das vendas, fatia de 7,9% e sinistro de 73,4%.

<img src="imagens/pagina4-estados.png" alt="Estados">

</details>

<img src="imagens/pagina1-resumo.png" alt="Página de resumo do dashboard">

</div>

## O pedido

É um cenário de treino. Um gestor fictício, do Planejamento Comercial, pede um painel que a diretoria leia rápido:

> Estamos ganhando ou perdendo espaço no mercado de seguro auto? E o crescimento da nossa carteira está saudável?

Usei os dados públicos da SUSEP, de janeiro de 2019 a setembro de 2026.

## Perdendo espaço desde 2024

Em 2023 a Bradesco teve a maior fatia da série: 12,47% de todo o seguro auto do país, em 3º lugar. Em 2024 vendeu 1,8% menos, com o mercado crescendo.

Depois voltou a crescer, só que devagar. De janeiro a setembro de 2026 cresceu 4,5%, contra 6,3% do mercado. A fatia está em 11,20% e a posição caiu para 4º.

## O resultado ainda é melhor que o do mercado, mas piorou

Para medir isso usei o combinado: de cada R$ 100 de prêmio ganho, quanto vai embora em sinistros e comissões. Quanto menor, melhor.

| | 2023 | jan a set de 2026 |
|---|---|---|
| Bradesco | 72,0% | 77,5% |
| Desse total, comissões | 14,9% | 17,8% |

O mercado está em 83,3% em 2026, então a Bradesco segue à frente. Mas perdeu 5,5 pontos em relação a 2023, um pouco mais da metade por causa das comissões e o resto por causa dos sinistros.

## Onde o risco aparece

Os cinco maiores estados concentram 60% das vendas. Em todos eles a Bradesco tem mais sinistro que o mercado, e a maior distância está em São Paulo.

| Estado | SP | PR | MG | RS | SC |
|---|---|---|---|---|---|
| Bradesco | 73,4% | 78,0% | 70,9% | 74,0% | 76,9% |
| Mercado | 64,3% | 72,4% | 70,6% | 69,5% | 72,8% |

São Paulo sozinho é 28,7% das vendas. Lá a fatia da Bradesco é de 7,9% (era 8,3% um ano antes), bem abaixo da média nacional.

![Página de estados](imagens/pagina4-estados.png)

## O que eu faria

| Ação | Quanto vale | Como saber se deu certo |
|---|---|---|
| 1. Rever preço e risco em São Paulo antes de vender mais | Cerca de R$ 140 milhões de sinistro acima do ritmo do mercado, de jan a set de 2026 | O sinistro do estado sair de 73,4% em direção aos 64,3% do mercado |
| 2. Acompanhar o combinado todo mês, separando sinistro de comissão | Cada ponto do combinado vale cerca de R$ 52 milhões em nove meses | O combinado parar de subir |
| 3. Entender a queda no Paraná e em Mato Grosso | Juntos, venderam R$ 140 milhões a menos em 2025 do que em 2023 | As vendas voltarem a crescer nos dois estados |

A conta de São Paulo multiplica a diferença de 9,1 pontos pelo prêmio do estado, R$ 1,54 bilhão. Ela dá o tamanho do problema, não é uma economia garantida.

## O que os dados não respondem

- A base não tem preço nem número de apólices. Ela mostra o que mudou e onde, mas não o porquê.
- O combinado não inclui despesas administrativas, impostos nem resultado financeiro. Ficar abaixo de 100% não quer dizer lucro.
- O sinistro por estado é o sinistro direto e não se compara com o número nacional.
- Em estados pequenos, o sinistro do mercado às vezes aparece com valores muito fora do normal.
- Em 2019 e 2020 a Allianz aparece como duas empresas, o que muda o ranking desses anos.

## Como fiz

```mermaid
flowchart LR
    A[Arquivos da SUSEP] --> B[SQL Server<br>limpa e organiza]
    B --> C[Power BI<br>modelo e medidas]
    C --> D[Dashboard<br>4 páginas]
```

Carreguei os arquivos CSV da base SES, tratei no SQL Server e conferi os totais por ano antes de levar para o Power BI. O que precisou de decisão:

| O que apareceu nos dados | O que fiz |
|---|---|
| Valores com vírgula, guardados como texto | Troquei a vírgula por ponto e converti para número |
| Alguns valores em notação científica, quase zero | Tratei como zero |
| Códigos com espaços sobrando no fim | Usei `TRIM` em todas as ligações |
| DPVAT dentro do grupo de automóveis | Deixei de fora |
| Em 2019, o total mensal e o total por estado diferem cerca de 0,4% | Mantive e registrei, a diferença vem da base |

O modelo é em estrela, com quatro tabelas de apoio e duas de valores. As contas principais estão explicadas em **[medidas-dax](medidas-dax/README.md)**, e o SQL das views está em **[sql](sql/dim_uf_e_views.sql)**.

<img src="imagens/modelo-relacionamentos.png" alt="Relacionamentos do modelo no Power BI" width="720">

## O dashboard

Dá para escolher o ano, e os números e textos mudam junto. No painel, K, M e B significam mil, milhão e bilhão.

| Página | O que mostra |
|---|---|
| [1. Resumo](docs/pagina-1-resumo.md) | A resposta em uma tela |
| [2. Mercado](docs/pagina-2-mercado.md) | Posição e concorrentes |
| [3. Crescimento saudável](docs/pagina-3-saude.md) | Sinistros, despesas e combinado |
| [4. Estados](docs/pagina-4-estados.md) | Onde ganha e onde perde |

<details>
<summary><h3>Ano a ano (clique para abrir)</h3></summary>
<br>

| Ano | Fatia e posição | O que aconteceu |
|---|---|---|
| 2019 | 11,41% · 2º | Ponto de partida da análise |
| 2020 | 11,11% · 2º | O mercado vendeu menos, e a Bradesco caiu ainda mais |
| 2021 | 11,76% · 3º | Vendeu mais que o mercado e recuperou espaço |
| 2022 | 12,38% · 4º | Maior salto de vendas, com o custo mais alto até então |
| 2023 | 12,47% · 3º | Maior fatia e menor custo da série |
| 2024 | 11,86% · 4º | Vendeu menos, com o mercado crescendo |
| 2025 | 11,25% · 4º | Voltou a crescer, devagar |
| 2026 (jan a set) | 11,20% · 4º | Vende mais que em 2025, abaixo do ritmo do mercado |

Nesta tabela, os anos fechados contam de janeiro a dezembro. Por isso 2025 aparece com 11,25%, enquanto o painel mostra 11,38% ao comparar os mesmos meses de 2026.

</details>

---

<div align="center">

**Autor: Thompson**

Contato: [tmlimawork@gmail.com](mailto:tmlimawork@gmail.com)

<sub>Projeto de estudo, sem vínculo com a Bradesco ou a SUSEP. Bandeiras: Wikimedia Commons.</sub>

</div>
