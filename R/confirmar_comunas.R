#' Confirmar que códigos de comuna corresponden con nombres y viceversa
#'
#' Compara una columna de códigos comunales con una columna de nombres de comuna, y avisa si es que hay casos donde ambas no coinciden (el nombre no tiene que ver con el código, o el código no corresponde al nombre).
#'
#'
#' @param datos Tabla de datos con columnas de códigos y nombres de comunas (por defecto, `codigo_comuna` y `nombre_comuna`, respectivamente.
#' @param codigo_comuna Columna del dataframe con los códigos de comunas (por defecto, `codigo_comuna`)
#' @param nombre_comuna Columna del dataframe con los nombres de comunas (por defecto, `nombre_comuna`)
#'
#' @returns Tabla de datos intacta, con mensajes de diagnóstico.
#' @seealso [territorial::validar_comunas()] y [territorial::validar_codigos_comunas()] para revisar la calidad de los nombres y códigos, y [territorial::limpiar_comunas()] para corregirlos. También [territorial::contar_comunas()] para revisar si faltan comunas en los datos.
#' @export
#'
#' @examples
#' territorios |>
#'   confirmar_comunas()
#'
#' # ejemplo de un caso discrepante
#' tibble::tibble(
#'   codigo_comuna = c(13101, 13102, 13123),
#'   nombre_comuna = c("Santiago", "Futaleufú", "Providencia")
#' ) |>
#'   confirmar_comunas()
confirmar_comunas <- function(
  datos,
  codigo_comuna = NULL,
  nombre_comuna = NULL
) {
  # la función sólo funciona con tablas
  if (!any(class(datos) %in% "data.frame")) {
    cli::cli_abort("Datos de tipo incompatible, debe ser un dataframe")
  }

  # extraer las variables
  codigo_expr <- rlang::enquo(codigo_comuna)
  nombre_expr <- rlang::enquo(nombre_comuna)

  # si no se especificaron las columnas, asumir que son `codigo_comuna` y `nombre_comuna`
  if (rlang::quo_is_null(codigo_expr)) {
    codigo_expr <- rlang::sym("codigo_comuna")
  }

  if (rlang::quo_is_null(nombre_expr)) {
    nombre_expr <- rlang::sym("nombre_comuna")
  }

  # revisar que las columnas existen
  if (!rlang::as_name(codigo_expr) %in% names(datos)) {
    cli::cli_abort(
      "La columna {.var {rlang::as_name(codigo_expr)}} no existe!"
    )
  }

  if (!rlang::as_name(nombre_expr) %in% names(datos)) {
    cli::cli_abort(
      "La columna {.var {rlang::as_name(nombre_expr)}} no existe!"
    )
  }

  # extraer las columnas del dataframe
  codigo_comuna <- dplyr::pull(dplyr::ungroup(datos), !!codigo_expr)
  nombre_comuna <- dplyr::pull(dplyr::ungroup(datos), !!nombre_expr)

  # los nombres siempre se comparan como caracter
  nombre_comuna <- as.character(nombre_comuna)

  # convertir códigos a nombres y comparar
  nombres_convertidos <- as_nombre_comuna(codigo_comuna) |> suppressWarnings()

  comparacion <- !is.na(nombre_comuna) &
    !is.na(nombres_convertidos) &
    nombres_convertidos == nombre_comuna

  # si hay discrepancias
  if (!all(comparacion)) {
    n_discrepancias <- sum(!comparacion)

    texto_discrepantes <- glue::glue(
      "{nombre_comuna[!comparacion]} ({codigo_comuna[!comparacion]})"
    ) |>
      redactar_comunas()

    texto_aviso <- cli::pluralize(
      "Confirmación de comunas: se detect{?ó/aron} {n_discrepancias} comuna{?s} discrepante{?s} con respecto a su código comunal:"
    )

    cli::cli_alert_danger("{texto_aviso} {texto_discrepantes}")

    cli::cli_alert_warning(
      "Dependiendo de la confiabilidad de los datos, usar {.fn territorial::limpiar_comunas} y/o {.fn territorial::validar_codigos_comunas} para planificar su limpieza."
    )

    # detectar nombres inválidos y aconsejar
    n_nombres_invalidos <- sum(
      !is_nombre_comuna(nombre_comuna) & !is.na(nombre_comuna)
    )

    if (n_nombres_invalidos > 0) {
      cli::cli_alert_info(
        "Se detect{?ó/aron} {n_nombres_invalidos} nombre{?s} de comuna inválido{?s}. Se recomienda aplicar {.fn territorial::validar_comunas}"
      )
    }

    # detectar códigos inválidos y aconsejar
    n_codigos_invalidos <- sum(
      !is_codigo_comuna(codigo_comuna) & !is.na(codigo_comuna)
    )

    if (n_codigos_invalidos > 0) {
      cli::cli_alert_info(
        "Se detect{?ó/aron} {n_codigos_invalidos} código{?s} de comuna inválido{?s}. Se recomienda aplicar {.fn territorial::validar_codigos_comunas}"
      )
    }
  } else {
    cli::cli_alert_success("Todas las comunas coinciden con sus códigos!")
  }

  return(invisible(datos))
}
