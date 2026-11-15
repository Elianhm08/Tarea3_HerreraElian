library(dplyr)
library(tidyverse)

#Recibe un dataframe con transacciones, una ventana de días y una k alerta
#Devuelve un df con fecha, numero de transacciones, media,desv y alerta

alerta.movil <- function(df, ventana, k.alerta) {
  conteo <- df %>% 
    group_by(fecha) %>% 
    summarise(n.tx = n(), .groups = "drop") %>% 
    arrange(fecha)
  
n <- nrow(conteo)

#Si se crean en el for y no tendrían resultados no se crean, además alerta es logica
conteo$media <- NA_real_
conteo$desv <- NA_real_
conteo$alerta <- NA

#j=t-v, t-1
#t mayor a v

for (t in seq.int(ventana + 1, n)) {
  
  anteriores <- conteo$n.tx[(t - ventana):(t - 1)]
  
  conteo$media[t] <- mean(anteriores)
  conteo$desv[t] <- sd(anteriores)
  
  conteo$alerta[t] <- (
    conteo$n.tx[t] >
      conteo$media[t] + k.alerta * conteo$desv[t]
  )
}

return(conteo)

}

# Recibe vector de montos positivos.
# Devuelve la MAD de Benford del vector recibido.


benford.mad <- function(x) {
  
  x <- x[!is.na(x) & x > 0]
  
  digito <- floor(x / 10^floor(log10(x)))
  
  p <- as.numeric(table(factor(digito, levels = 1:9))) /
    length(digito)
  
  d <- 1:9
  
  B <- log10(1 + 1 / d)
  
  mad <- sum(abs(p - B)) / 9
  
  return(mad)
}


# Recibe df de transacciones, canal y los cantones.
# Devuelve tabla por canton con n, MAD y clasificacion.

benford.canton <- function(df, canal., cantones) {
  
  resultado <- df %>% 
    filter(canal == canal.) %>% 
    group_by(cod_canton) %>% 
    summarise(
      n = n(),
      mad = benford.mad(monto_crc),
      .groups = "drop"
    ) %>% 
    left_join(cantones, by = "cod_canton") %>% 
    mutate(
      clase = case_when(
        mad <= 0.006 ~ "Conformidad cercana",
        mad <= 0.012 ~ "Conformidad aceptable",
        mad <= 0.015 ~ "Conformidad marginal",
        mad > 0.015 ~ "No conformidad"
      )
    ) %>% 
    select(cod_canton, canton, n, mad, clase) %>% 
    arrange(desc(mad))
  
  return(resultado)
}


# Recibe transacciones, tasa efectiva anual y canal
# Devuelve: lista con tabla de cada mes con monto y factor, tasa mensual, VA e interes.

valor.acumulado <- function(df, tasa.anual, canal.) {
  
  datos <- df %>%
    filter(canal == canal.)
  
  tabla <- datos %>%
    mutate(mes = as.integer(format(fecha, "%m"))) %>%
    group_by(mes) %>%
    summarise(
      monto = sum(monto_crc),
      .groups = "drop"
    ) %>%
    arrange(mes)
  
  tasa.mensual <- (1 + tasa.anual)^(1/12) - 1
  
  tabla <- tabla %>%
    mutate(
      factor = (1 + tasa.mensual)^(12 - mes)
    )
  
  va <- sum(tabla$monto * tabla$factor)
  
  interes <- va - sum(tabla$monto)
  
  return(list(
    tabla = tabla,
    tasa.mensual = tasa.mensual,
    va = va,
    interes = interes
  ))
}
