# Cyclistic bike-share analysis

Análise exploratória de dados realizada em R para identificar diferenças de comportamento entre usuários casuais e membros da Cyclistic, uma empresa fictícia de compartilhamento de bicicletas.

O projeto faz parte de um estudo de caso de análise de dados, com foco em limpeza, transformação, visualização e geração de insights de negócio.

## Objetivo

O objetivo deste projeto é analisar padrões de uso das bicicletas por tipo de usuário, comparando usuários `casual` e `member`.

A análise busca responder perguntas como:

- Qual tipo de usuário realiza mais viagens?
- Usuários casuais e membros utilizam o serviço em dias diferentes?
- Existe diferença na duração média das viagens?
- Quais são os horários de maior uso?
- Há sazonalidade no volume de viagens?
- Que estratégias podem ajudar a converter usuários casuais em membros?

## Ferramentas utilizadas

- R
- tidyverse
- dplyr
- ggplot2
- lubridate
- janitor
- scales
- glue

## Base de dados

O projeto utiliza arquivos mensais de viagens da Cyclistic/Divvy, referentes ao período de abril de 2021 a março de 2022.

Arquivos utilizados:

```text
202104-divvy-tripdata.csv
202105-divvy-tripdata.csv
202106-divvy-tripdata.csv
202107-divvy-tripdata.csv
202108-divvy-tripdata.csv
202109-divvy-tripdata.csv
202110-divvy-tripdata.csv
202111-divvy-tripdata.csv
202112-divvy-tripdata.csv
202201-divvy-tripdata.csv
202202-divvy-tripdata.csv
202203-divvy-tripdata.csv
```

Os arquivos brutos não foram incluídos neste repositório devido ao tamanho. Para executar o projeto, é necessário baixar os arquivos CSV mensais e colocá-los dentro da pasta:

```text
data/raw
```

## Estrutura do projeto

```text
cyclistic-bike-share-analysis/
│
├── cyclistic_analysis.R
├── README.md
│
├── data/
│   └── raw/
│       ├── 202104-divvy-tripdata.csv
│       ├── 202105-divvy-tripdata.csv
│       ├── 202106-divvy-tripdata.csv
│       ├── 202107-divvy-tripdata.csv
│       ├── 202108-divvy-tripdata.csv
│       ├── 202109-divvy-tripdata.csv
│       ├── 202110-divvy-tripdata.csv
│       ├── 202111-divvy-tripdata.csv
│       ├── 202112-divvy-tripdata.csv
│       ├── 202201-divvy-tripdata.csv
│       ├── 202202-divvy-tripdata.csv
│       └── 202203-divvy-tripdata.csv
│
├── outputs/
│   ├── summary_by_user.csv
│   ├── summary_by_weekday.csv
│   ├── summary_by_hour.csv
│   ├── summary_by_month.csv
│   └── insights_summary.txt
│
└── plots/
    ├── rides_by_user_type.png
    ├── avg_duration_by_user_type.png
    ├── rides_by_weekday.png
    ├── rides_by_hour.png
    └── monthly_trend.png
```

## Etapas da análise

1. Carregamento dos pacotes.
2. Leitura de múltiplos arquivos CSV.
3. Consolidação dos arquivos em uma única base.
4. Padronização dos nomes das colunas.
5. Conversão das colunas de data e hora.
6. Criação da variável de duração da viagem em minutos.
7. Criação de variáveis auxiliares:
   - data da viagem;
   - hora do dia;
   - dia da semana;
   - mês.
8. Remoção de registros inválidos.
9. Cálculo de estatísticas gerais.
10. Análise por tipo de usuário.
11. Análise por dia da semana.
12. Análise por hora do dia.
13. Análise por mês.
14. Criação de visualizações.
15. Exportação de tabelas-resumo e insights.

## Tratamento dos dados

Durante a preparação da base, foram realizadas as seguintes etapas:

- Padronização dos nomes das colunas com `clean_names()`.
- Conversão das colunas `started_at` e `ended_at` para formato de data e hora.
- Cálculo da duração da viagem em minutos.
- Extração de data, hora, dia da semana e mês.
- Remoção de registros com datas ausentes.
- Remoção de viagens com duração menor ou igual a zero.
- Conversão da variável `member_casual` para fator.

## Análises realizadas

### Viagens por tipo de usuário

Comparação do volume total de viagens entre usuários casuais e membros.

### Duração média por tipo de usuário

Análise da duração média e mediana das viagens por categoria de usuário.

### Viagens por dia da semana

Comparação do uso do serviço ao longo da semana, identificando diferenças entre dias úteis e fins de semana.

### Viagens por hora do dia

Análise dos horários de maior uso, permitindo observar padrões de deslocamento.

### Tendência mensal

Avaliação da evolução mensal do número de viagens por tipo de usuário.

## Visualizações geradas

O script gera os seguintes gráficos:

- `rides_by_user_type.png`: número de viagens por tipo de usuário.
- `avg_duration_by_user_type.png`: duração média da viagem por tipo de usuário.
- `rides_by_weekday.png`: viagens por dia da semana por tipo de usuário.
- `rides_by_hour.png`: padrão horário de viagens por tipo de usuário.
- `monthly_trend.png`: tendência mensal de viagens por tipo de usuário.

## Principais insights

- Usuários casuais tendem a concentrar maior volume de viagens nos fins de semana.
- Usuários membros tendem a realizar viagens mais curtas e com maior concentração em horários típicos de deslocamento.
- O comportamento dos membros sugere uso mais recorrente e ligado à rotina.
- O comportamento dos usuários casuais sugere uso mais recreativo ou ocasional.
- Há oportunidade de conversão de usuários casuais em membros por meio de campanhas direcionadas após uso recorrente nos fins de semana.

## Recomendações de negócio

- Criar campanhas específicas para usuários casuais com uso recorrente aos fins de semana.
- Oferecer benefícios de assinatura para usuários casuais que utilizam o serviço com frequência.
- Direcionar ações promocionais para períodos de maior uso casual.
- Usar os padrões por hora e dia da semana para melhorar a disponibilidade de bicicletas.
- Monitorar a sazonalidade mensal para planejar campanhas e operação.

## Como executar o projeto

1. Baixe os arquivos CSV mensais da Cyclistic/Divvy.
2. Crie uma pasta chamada `data/raw` dentro do projeto.
3. Coloque todos os arquivos `.csv` dentro da pasta `data/raw`.
4. Abra o arquivo `cyclistic_analysis.R` no RStudio.
5. Confira se o caminho dos dados está configurado assim:

```r
data_path <- "data/raw"
output_path <- "outputs"
plot_path <- "plots"
```

6. Execute o script.

O script irá:

- ler todos os arquivos `.csv` da pasta `data/raw`;
- consolidar os dados em uma única base;
- limpar e transformar as colunas;
- criar variáveis de data, hora, dia da semana e mês;
- calcular estatísticas e tabelas-resumo;
- gerar gráficos em PNG;
- exportar arquivos de saída com os principais resumos.

Os gráficos serão salvos na pasta:

```text
plots
```

Os arquivos-resumo serão salvos na pasta:

```text
outputs
```

## Conclusão

Este projeto demonstra um fluxo completo de análise exploratória em R, desde a consolidação e limpeza dos dados até a criação de visualizações e geração de insights de negócio.

A análise permitiu identificar diferenças relevantes entre usuários casuais e membros, apoiando recomendações voltadas à conversão de clientes, retenção e planejamento operacional.
