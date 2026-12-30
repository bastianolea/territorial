#' Compara las columnas de códigos y nombres de comuna, e indica casos donde ambas discrepen.

codigo_comuna <- territorios$codigo_comuna
nombre_comuna <- territorios$nombre_comuna

# nombre_comuna <- c(nombre_comuna[1:10], "Perro", "Gato", nombre_comuna[13:length(nombre_comuna)])
# nombre_comuna <- c(nombre_comuna[1:10], "Gato", nombre_comuna[12:length(nombre_comuna)])
# nombre_comuna <- c(nombre_comuna[1:10], NA, nombre_comuna[12:length(nombre_comuna)])
# codigo_comuna <- c(codigo_comuna[1:10], NA, codigo_comuna[12:length(codigo_comuna)])

nombres_convertidos <- as_nombre_comuna(codigo_comuna)

comparacion <- nombres_convertidos == nombre_comuna &
  !is.na(nombre_comuna) &
  !is.na(nombres_convertidos)

# si hay discrepancias
if (!all(comparacion)) {
  n_discrepancias <- sum(!comparacion)

  texto_discrepantes <- glue::glue(
    "{nombre_comuna[!comparacion]} ({codigo_comuna[!comparacion]})"
  ) |>
    redactar_comunas()

  texto_aviso <- cli::pluralize(
    "Se detec{?tó/aron} {n_discrepancias} comuna{?s} discrepante{?s}:"
  )

  cli::cli_warn("{texto_aviso} {texto_discrepantes}")

  cli::cli_alert_danger(
    "Dependiendo de la columna con información más confiable, usar {.fn territorial::limpiar_comunas} y/o {.fn territorial::limpiar_regiones}, y luego convertir a código de comuna o a nombre de comuna según corresponda, usando {.fn territorial::as_codigo_comuna} o {.fn territorial::as_nombre_comuna}, respectivamente."
  )

  # detectar nombres o códigos inválidos y aconsejar
  if (!all(is_nombre_comuna(nombre_comuna))) {
    cli::cli_alert_info(
      "Se detect{?ó/aron} {sum(!is_codigo_comuna(nombre_comuna))} nombre{?s} de comuna inválido{?s}. Se recomienda aplicar {.fn territorial::validar_comunas}"
    )
  }
  if (!all(is_codigo_comuna(codigo_comuna))) {
    cli::cli_alert_info(
      "Se detect{?ó/aron} {sum(!is_codigo_comuna(codigo_comuna))} código{?s} de comuna inválido{?s}. Se recomienda aplicar {.fn territorial::validar_codigos_comunas}"
    )
  }
}
