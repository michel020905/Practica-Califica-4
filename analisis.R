# Practica calificada: Sistematizacion y metodos estadisticos
# Ejecutar desde la raiz del proyecto con: source("analisis.R")

# 1. Comprobar y cargar datos usando una ruta relativa
archivo_datos <- file.path("datos", "practica.csv")
if (!file.exists(archivo_datos)) {
  stop("No se encontro datos/practica.csv. Abra el proyecto en su carpeta raiz.")
}

datos <- read.csv(archivo_datos, na.strings = c("", "NA"), stringsAsFactors = FALSE)

# 2. Verificar estructura, identificadores y rangos
columnas_esperadas <- c("id", "horas", "puntaje")
if (!all(columnas_esperadas %in% names(datos))) {
  stop("El CSV debe contener las columnas: id, horas y puntaje.")
}
if (anyDuplicated(datos$id)) stop("Hay identificadores id duplicados.")
if (!is.numeric(datos$horas) || !is.numeric(datos$puntaje)) {
  stop("Las columnas horas y puntaje deben ser numericas.")
}
if (any(datos$horas < 0, na.rm = TRUE)) stop("Se encontraron horas negativas.")
if (any(datos$puntaje < 0 | datos$puntaje > 20, na.rm = TRUE)) {
  stop("Se encontraron puntajes fuera del rango 0 a 20.")
}

# 3. Identificar registros recibidos, analizados y excluidos
pares_completos <- complete.cases(datos[, c("horas", "puntaje")])
datos_validos <- datos[pares_completos, ]
datos_excluidos <- datos[!pares_completos, ]

cat("Registros recibidos:", nrow(datos), "\n")
cat("Pares completos analizados:", nrow(datos_validos), "\n")
cat("Registros excluidos:", nrow(datos_excluidos), "\n")
if (nrow(datos_excluidos) > 0) {
  cat("ID excluido por dato faltante:", paste(datos_excluidos$id, collapse = ", "), "\n")
}

if (nrow(datos_validos) < 3) stop("Se requieren al menos 3 pares completos para el analisis.")

# 4. Estadistica descriptiva muestral
media_horas <- mean(datos_validos$horas)
sd_horas <- sd(datos_validos$horas)
media_puntaje <- mean(datos_validos$puntaje)
sd_puntaje <- sd(datos_validos$puntaje)

resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n = c(nrow(datos_validos), nrow(datos_validos)),
  media = c(media_horas, media_puntaje),
  desviacion_estandar_muestral = c(sd_horas, sd_puntaje)
)

# 5. Correlacion de Pearson bilateral e IC del 95 %
prueba <- cor.test(
  datos_validos$horas,
  datos_validos$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)

# 6. Crear carpeta de resultados y guardar los cuatro productos solicitados
if (!dir.exists("resultados")) dir.create("resultados", recursive = TRUE)

write.csv(resumen, file = file.path("resultados", "resumen.csv"), row.names = FALSE)

png(file.path("resultados", "dispersion.png"), width = 1200, height = 900, res = 150)
plot(
  datos_validos$horas, datos_validos$puntaje,
  main = "Horas semanales de practica y puntaje de estadistica",
  xlab = "Horas semanales de practica con R",
  ylab = "Puntaje de evaluacion (sobre 20)",
  pch = 19, col = "navy"
)
abline(lm(puntaje ~ horas, data = datos_validos), lty = 2, lwd = 2, col = "darkred")
dev.off()

texto_correlacion <- c(
  "CORRELACION DE PEARSON",
  paste("Registros recibidos:", nrow(datos)),
  paste("Pares completos analizados:", nrow(datos_validos)),
  paste("Registro(s) excluido(s):", if (nrow(datos_excluidos)) paste(datos_excluidos$id, collapse = ", ") else "Ninguno"),
  paste("n =", nrow(datos_validos)),
  paste("r =", unname(prueba$estimate)),
  paste("p =", prueba$p.value),
  paste("IC 95%: [", prueba$conf.int[1], ", ", prueba$conf.int[2], "]"),
  paste("Media de horas =", media_horas, "| DE muestral =", sd_horas),
  paste("Media de puntaje =", media_puntaje, "| DE muestral =", sd_puntaje),
  "Prueba bilateral; nivel de significancia alfa = 0.05."
)
writeLines(texto_correlacion, file.path("resultados", "correlacion.txt"))

writeLines(capture.output(sessionInfo()), file.path("resultados", "sesion.txt"))

cat("\nAnalisis finalizado. Revise la carpeta resultados/.\n")
cat("n =", nrow(datos_validos), "| r =", unname(prueba$estimate), "| p =", prueba$p.value, "\n")
