#' Validación de calidad de códigos únicos territoriales de comunas de Chile
#'
#' Esta función recibe una variable con códigos únicos territoriales de comunas de un dataframe, o un vector con códigos de comunas, y retorna una evaluación de su calidad. Cada código se clasifica como válido (existe en [territorial::territorios]), antiguo o desactualizado (corresponde a un código histórico en [territorial::cut_historicos]) o inválido (no corresponde a ningún código conocido, incluidos los `NA`).
#'
#' Funciona tanto con un dataframe (si la columna se llama `codigo_comuna` no es necesario especificarla), o un vector que contenga los códigos de comunas a evaluar. La función solamente retorna avisos cuando existan problemas, y retorna los datos de manera invisible. Para más información sobre los códigos únicos territoriales, revisa la viñeta \code{vignette("codigos_unicos_territoriales", package = "territorial")}
#'
#' @param datos Dataframe con una columna de códigos de comunas, o vector de códigos de comunas
#' @param variable Columna del dataframe con los códigos de comunas (se pasa sin comillas, p.ej. `codigo_comuna`)
#'
#' @returns Dataframe o vector intacto pero en modo invisible, con mensajes de diagnóstico si se encuentran problemas de calidad
#' @seealso [validar_comunas()] para validar nombres de comunas, [is_codigo_comuna()] e [is_codigo_comuna_antiguo()] para evaluar códigos individualmente, y [actualizar_codigo_comuna()] para corregir códigos desactualizados.
#' @export
#'
#' @examples
#' validar_codigos_comunas(c(1101, 1102, 8408, 999, NA))
#'
#' territorial::territorios |> validar_codigos_comunas(codigo_comuna)
#'
#' # si ya existe una columna `codigo_comuna`, puede omitirse el argumento
#' territorial::territorios |> validar_codigos_comunas()
#'
validar_codigos_comunas <- function(
  datos,
  variable = NULL
) {
  # codigo_comuna <- codigos_comunas()[10:20]
  # codigo_comuna <- c(codigos_comunas()[10:15], cut_historicos_l$codigo_comuna_historico[1:5])
  # codigo_comuna <- c(codigos_comunas()[10:15], 999, cut_historicos_l$codigo_comuna_historico[1:5])
  # codigo_comuna <- c(codigos_comunas()[10:15], 999, cut_historicos_l$codigo_comuna_historico[1:5], NA)

  # la función funciona con tablas o vectores, y con especificar la columna o sin especificarla (se asume que es `codigo_comuna`)
  # si es una tabla, extraer columna como vector
  if (any(class(datos) %in% "data.frame")) {
    # extraer la variable
    col_expr <- rlang::enquo(variable)

    # si no se especificó la columna, asumir que es codigo_comuna
    if (rlang::quo_is_null(col_expr)) {
      col_expr <- rlang::sym("codigo_comuna")
    }

    # revisar que la columna existe
    if (!rlang::as_name(col_expr) %in% names(datos)) {
      cli::cli_abort(
        "La columna {.var {rlang::as_name(col_expr)}} no existe!"
      )
    }

    # extraer la columna del dataframe
    codigo_comuna <- dplyr::pull(dplyr::ungroup(datos), !!col_expr)

    # si es un vector, se toma el vector
  } else if (is.vector(datos) && !is.list(datos)) {
    codigo_comuna <- datos

    # si no es ni dataframe ni vector, error
  } else {
    cli::cli_abort("Datos de tipo incompatible, debe ser dataframe o vector")
  }

  # si no es numérico, avisar y convertir
  if (is.character(codigo_comuna)) {
    cli::cli_warn(
      "El código comunal `codigo_comuna` no es de tipo numérico. Se recomienda convertir con {.fun base::as.numeric}"
    )
    codigo_comuna <- as.numeric(codigo_comuna)
  }

  # evaluar -----
  validos <- codigo_comuna %in% codigos_comunas()

  antiguos <- codigo_comuna %in% codigos_comunas_antiguos()

  invalidos <- !validos & !antiguos

  total <- length(codigo_comuna)

  # emitir mensajes ----

  ## válidos ----
  if (any(validos)) {
    texto <- redactar_comunas(codigo_comuna[validos], 6)

    cli::cli_alert_success(
      "De los {total} códigos comunales, {sum(validos)} {?es/son} válido{?/s}: {texto}."
    )
  }

  ## antiguos ----
  if (any(antiguos)) {
    texto <- redactar_comunas(codigo_comuna[antiguos], 6)

    cli::cli_alert_warning(
      "De los {total} códigos comunales, {sum(antiguos)} {?es/son} antiguo{?/s} o desactualizado{?/s}: {texto}.
      Usa {.fun territorial::actualizar_codigo_comuna} para corregirlos."
    )
  }

  ## inválidos ----
  if (any(invalidos)) {
    # separar códigos numéricos inválidos de los NA
    invalidos_numericos <- invalidos & !is.na(codigo_comuna)

    textos <- character()

    if (any(invalidos_numericos)) {
      textos <- redactar_comunas(codigo_comuna[invalidos_numericos], 6)
    }

    if (any(is.na(codigo_comuna[invalidos]))) {
      textos <- c(textos, "valores NA")
    }

    texto <- paste(textos, collapse = ", y ")

    cli::cli_alert_warning(
      "De los {total} códigos comunales, {sum(invalidos)} no {?es/son} válido{?/s}: {texto}.
      Si tienes nombres de comuna, usa {.fun territorial::validar_comunas} y luego {.fun territorial::as_codigo_comuna} para generar códigos de comunas."
    )
  }

  return(invisible(datos))
}
