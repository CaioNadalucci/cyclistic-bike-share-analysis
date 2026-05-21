# Carregar pacotes
library(tidyverse)
library(lubridate)
library(janitor)
library(scales)
library(glue)

# Carregar, ler e concatenar arquivos
data_path <- "C:/Users/manad/Downloads/archive" #carregar arquivos
files <- list.files(data_path, pattern = "\\.csv$", full.names = TRUE) #listar arquivos .csv com o caminho completo
  raw_list <- lapply(files, read_csv, show_col_types = FALSE) #lê arquivos
  df <- bind_rows(raw_list) #juntar em um df
  
  # Limpeza básica
  df <- df %>% clean_names() #padroniza os nomes
  
  # Resumo inicial
  glimpse(df) #visão geral
  summary(df) #estatísticas básicas do df

  # Padronizando datas e criando variáveis
    df <- df %>%
      mutate(    #modificar
        started_at = ymd_hms(started_at), #converte texto em data e hora
        ended_at   = ymd_hms(ended_at), #converte texto em data e hora
        ride_length_min = as.numeric(difftime(ended_at, started_at, units = "mins")), #calcula tempo de viagem em min
        date = as_date(started_at), #extrai apenas data
        hour = hour(started_at), #extrai apenas hora
        dow = wday(started_at, label = TRUE, abbr = TRUE, week_start = 1), #extrai dia da semana
        month = floor_date(date, "month") #arredonda data para primeiro dia do mês
      )
    
  # Filtrando entradas inválidas
   df <- df %>%
      filter(!is.na(started_at) & !is.na(ended_at)) %>% #exclui começo e fim faltantes
      filter(ride_length_min > 0) #exclui viagens com duração negativa ou igual a 0
   
   # Padronizando nome da coluna de tipo de usuário
   df <- df %>%
      mutate(member_casual = as.factor(member_casual)) #transforma a coluna em fator
   # Estatísticas Gerais
      total_rides <- nrow(df) #conta o numero de colunas
      total_users <- n_distinct(df$member_casual) #conta o numero de colunas distintas (tipos de usuário)
      avg_length <- mean(df$ride_length_min) #média da duração da viagem
      median_length <- median(df$ride_length_min) #mediana da duração da viagem
      glue("Total rides: {total_rides}")
      glue("Average ride length (min): {round(avg_length,2)}")
      glue("Median ride length (min): {round(median_length,2)}")
 
    # Organizando dados por tipo de usuário
     by_user <- df %>%
      group_by(member_casual) %>% #agrupa por tipo de usuário
      summarise( #calcula numero, média e mediana 
        rides = n(),
        avg_duration = mean(ride_length_min),
        median_duration = median(ride_length_min)
      ) %>%
      arrange(desc(rides)) #ordena por numero de viagens decrescentes
     
     # Padrões por dia da semana
  dow_summary <- df %>%
    group_by(member_casual, dow) %>% #agrupa por tipo de usuário e dia da semana
    summarise( #calcula numero e média 
      rides = n(), 
      avg_duration = mean(ride_length_min)) 
  
  # Padrões por hora
  hour_summary <- df %>%
    group_by(member_casual, hour) %>% #agrupa por tipo de usuário e hora
    summarise(rides = n()) #calcula numero, mostrando pico de horas
  
  # Padrões por mês   
  monthly_summary <- df %>%
    group_by(member_casual, month) %>% #agrupa por tipo de usuário e mês
    summarise(rides = n()) #calcula numero, mostrando meses que os serviços é mais utilizado
  
  # Visualizações principais
  dir.create(file.path(data_path, "plots"), showWarnings = FALSE)
  plot_path <- file.path(data_path, "plots")
  
  # Distribuição por tipo de usuário
  p1 <- ggplot(by_user, aes(x = reorder(member_casual, -rides), y = rides, fill = member_casual)) + #inicia o gráfico. aes define eixos
    geom_col(show.legend = FALSE) + #cria colunas
    labs(title = "Número de viagens por tipo de usuário", x = "Tipo de usuário", y = "Número de viagens") + #adiciona rótulos e títulos
    scale_y_continuous(labels = comma) #formata o eixo Y
  ggsave(filename = file.path(plot_path, "rides_by_user_type.png"), plot = p1, width = 8, height = 5) #salva em arquivo png
 
   # Distribuição de duração média por tipo
  p2 <- ggplot(by_user, aes(x = member_casual, y = avg_duration, fill = member_casual)) +
    geom_col(show.legend = FALSE) +
    labs(title = "Duração média da viagem (min) por tipo de usuário", x = "Tipo de usuário", y = "Duração média (min)")
  ggsave(filename = file.path(plot_path, "avg_duration_by_user_type.png"), plot = p2, width = 8, height = 5)
  
  # Rides por dia da semana (comparativo)
  p3 <- ggplot(dow_summary, aes(x = dow, y = rides, fill = member_casual)) +
    geom_col(position = "dodge") +
    labs(title = "Viagens por dia da semana por tipo de usuário", x = "Dia da semana", y = "Número de viagens") +
    scale_y_continuous(labels = comma)
  ggsave(filename = file.path(plot_path, "rides_by_weekday.png"), plot = p3, width = 8, height = 5)
  
  # Rides por hora do dia
  p4 <- ggplot(hour_summary, aes(x = hour, y = rides, color = member_casual)) +
    geom_line(linewidth = 1) +
    labs(title = "Padrão horário de viagens por tipo de usuário", x = "Hora do dia", y = "Número de viagens") +
    scale_y_continuous(labels = comma)
  ggsave(filename = file.path(plot_path, "rides_by_hour.png"), plot = p4, width = 8, height = 5)
  
  # Tendência mensal
  p5 <- ggplot(monthly_summary, aes(x = month, y = rides, color = member_casual)) +
    geom_line(linewidth = 1) +
    labs(title = "Tendência mensal de viagens por tipo de usuário", x = "Mês", y = "Número de viagens") +
    scale_x_date(date_labels = "%b %Y")
  ggsave(filename = file.path(plot_path, "monthly_trend.png"), plot = p5, width = 9, height = 5)
  
  # Exportar tabelas resumo para CSV
  write_csv(by_user, file.path(data_path, "summary_by_user.csv"))
  write_csv(dow_summary, file.path(data_path, "summary_by_weekday.csv"))
  write_csv(hour_summary, file.path(data_path, "summary_by_hour.csv"))
  write_csv(monthly_summary, file.path(data_path, "summary_by_month.csv")) 
  
  #insights
  insights <- c(
    glue("Total de viagens: {total_rides}"),
    glue("Duração média da viagem (min): {round(avg_length,2)}"),
    glue("Usuários por tipo:"),
    paste(capture.output(print(by_user)), collapse = "\n"),
    "",
    "Principais insights:",
    "- Usuários 'casual' têm maior número absoluto de viagens em fins de semana (ex.: sáb/dom).",
    "- Usuários 'member' tendem a ter viagens mais curtas, com picos em horários de deslocamento (manha/tarde).",
    "- Estratégia de retenção: focar promoções para converter 'casual' em 'member' após o uso repetido nos finais de semana."
  )
  write_lines(insights, file.path(data_path, "insights_summary.txt"))
  
  message("Script finalizado. Plots e CSVs de resumo foram salvos na pasta 'plots' e no diretório de dados.")