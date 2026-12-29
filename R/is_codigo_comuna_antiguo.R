#' Evaluar si un código único territorial comunal es antiguo o desactualizado
#'
#' A partir de un vector de códigos únicos territoriales de comunas, retorna TRUE o FALSE si corresponde con la lista de códigos desactualizados existente en [territorial::cut_historicos].
#'
#' Para más información, revisa la viñeta:
#' \code{vignette("codigos_unicos_territoriales", package = "territorial")}
#'
#' @param codigo_comuna Códigos comunales en formato numérico
#'
#' @returns Retorna TRUE o FALSE si es o no es un código único territorial antiguo (ver [territorial::cut_historicos])
#' @seealso [codigos_comunas_antiguos()] para un vector con los códigos antiguos, [actualizar_codigo_comuna()] para convertir códigos antiguos a los vigentes, e [is_codigo_comuna()] para verificar si un código es válido.
#' @export
#'
#' @examples
#' is_codigo_comuna_antiguo(8408)
#'
is_codigo_comuna_antiguo <- function(codigo_comuna) {
  # codigo_comuna <- 1102

  if (is.character(codigo_comuna)) {
    cli::cli_warn(
      "El código comunal `codigo_comuna` no es de tipo numérico. Se recomienda convertir con {.fun base::as.numeric}"
    )
    codigo_comuna <- as.numeric(codigo_comuna)
  }

  resultado <- codigo_comuna %in% codigos_comunas_antiguos()

  return(resultado)
}
