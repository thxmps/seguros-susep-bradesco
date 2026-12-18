-- dim_uf: tabela criada para dar nome e região a cada sigla de estado,
-- usada na análise por estado do dashboard
CREATE TABLE dw.dim_uf (
    uf      CHAR(2)      NOT NULL PRIMARY KEY,
    estado  NVARCHAR(50) NOT NULL,
    regiao  NVARCHAR(20) NOT NULL
);

INSERT INTO dw.dim_uf (uf, estado, regiao)
VALUES
    ('AC', 'Acre',                'Norte'),
    ('AL', 'Alagoas',             'Nordeste'),
    ('AM', 'Amazonas',            'Norte'),
    ('AP', 'Amapá',               'Norte'),
    ('BA', 'Bahia',               'Nordeste'),
    ('CE', 'Ceará',               'Nordeste'),
    ('DF', 'Distrito Federal',    'Centro-Oeste'),
    ('ES', 'Espírito Santo',      'Sudeste'),
    ('GO', 'Goiás',               'Centro-Oeste'),
    ('MA', 'Maranhão',            'Nordeste'),
    ('MG', 'Minas Gerais',        'Sudeste'),
    ('MS', 'Mato Grosso do Sul',  'Centro-Oeste'),
    ('MT', 'Mato Grosso',         'Centro-Oeste'),
    ('PA', 'Pará',                'Norte'),
    ('PB', 'Paraíba',             'Nordeste'),
    ('PE', 'Pernambuco',          'Nordeste'),
    ('PI', 'Piauí',               'Nordeste'),
    ('PR', 'Paraná',              'Sul'),
    ('RJ', 'Rio de Janeiro',      'Sudeste'),
    ('RN', 'Rio Grande do Norte', 'Nordeste'),
    ('RO', 'Rondônia',            'Norte'),
    ('RR', 'Roraima',             'Norte'),
    ('RS', 'Rio Grande do Sul',   'Sul'),
    ('SC', 'Santa Catarina',      'Sul'),
    ('SE', 'Sergipe',             'Nordeste'),
    ('SP', 'São Paulo',           'Sudeste'),
    ('TO', 'Tocantins',           'Norte');


-- views criadas para levar os dados ao power bi (rode uma por vez)
IF SCHEMA_ID('bi') IS NULL
    EXEC('CREATE SCHEMA bi');

-- calendário até o último mês com dados
CREATE OR ALTER VIEW bi.vw_dim_data AS
SELECT
    d.data,
    d.ano,
    d.mes,
    d.nome_mes,
    d.trimestre,
    d.ano_mes,
    CASE WHEN d.mes <= u.mes_corte THEN 1 ELSE 0 END  AS no_periodo_comparavel
FROM dw.dim_data AS d
CROSS JOIN (
    SELECT
        MAX(data)         AS ultima_data,
        MONTH(MAX(data))  AS mes_corte
    FROM dw.fato_seguros_mensal
) AS u
WHERE d.data <= u.ultima_data;

-- seguradoras, separando a bradesco das demais
CREATE OR ALTER VIEW bi.vw_dim_seguradora AS
SELECT
    s.cod_seguradora,
    s.seguradora,
    CASE
        WHEN s.cod_seguradora = '05312' THEN 'Bradesco Auto/RE'
        ELSE 'Demais seguradoras'
    END  AS segmento_analise
FROM dw.dim_seguradora AS s
WHERE EXISTS (SELECT 1 FROM dw.fato_seguros_mensal AS f WHERE f.cod_seguradora = s.cod_seguradora)
   OR EXISTS (SELECT 1 FROM dw.fato_seguros_uf     AS f WHERE f.cod_seguradora = s.cod_seguradora);

-- ramos, separando o auto
CREATE OR ALTER VIEW bi.vw_dim_ramo AS
SELECT
    r.cod_ramo,
    r.ramo,
    r.cod_grupo,
    r.grupo,
    CASE
        WHEN r.cod_grupo = '05' THEN 'Auto'
        ELSE 'Ramos elementares'
    END  AS segmento_mercado
FROM dw.dim_ramo AS r
WHERE EXISTS (SELECT 1 FROM dw.fato_seguros_mensal AS f WHERE f.cod_ramo = r.cod_ramo)
   OR EXISTS (SELECT 1 FROM dw.fato_seguros_uf     AS f WHERE f.cod_ramo = r.cod_ramo);

-- estados
CREATE OR ALTER VIEW bi.vw_dim_uf AS
SELECT
    uf,
    estado,
    regiao
FROM dw.dim_uf;

-- valores por mês
CREATE OR ALTER VIEW bi.vw_fato_seguros_mensal AS
SELECT
    data,
    cod_seguradora,
    cod_ramo,
    premio_direto,
    premio_ganho,
    sinistro_ocorrido,
    despesa_comercial
FROM dw.fato_seguros_mensal;

-- valores por estado
CREATE OR ALTER VIEW bi.vw_fato_seguros_uf AS
SELECT
    data,
    cod_seguradora,
    cod_ramo,
    uf,
    premio_direto,
    sinistro_direto
FROM dw.fato_seguros_uf;
