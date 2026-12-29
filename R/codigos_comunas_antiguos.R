#' Códigos antiguos o históricos de comunas de Chile
#'
#' Vector numérico que contiene los códigos únicos territoriales históricos de las comunas de Chile, es decir, aquellos que han sido reemplazados por un código vigente a través de los años. Estos códigos ya no corresponden a una comuna vigente en la tabla [territorial::territorios], por lo que conviene actualizarlos antes de usarlos en cruces o análisis.
#'
#' Los códigos se obtienen desde la columna `codigo_comuna_historico` de la tabla [territorial::cut_historicos], y cada uno puede convertirse a su código vigente con [actualizar_codigo_comuna()].
#'
#' Para más información, revisa la viñeta:
#' \code{vignette("codigos_unicos_territoriales", package = "territorial")}
#'
#' @returns Vector numérico con los códigos únicos territoriales antiguos o históricos de comunas de Chile
#' @seealso [codigos_comunas()] para el vector con los códigos vigentes, [is_codigo_comuna_antiguo()] para verificar si un código es antiguo, y [actualizar_codigo_comuna()] para convertir códigos antiguos a los vigentes.
#' @export
#'
#' @examples
#' codigos_comunas_antiguos()
#'
codigos_comunas_antiguos <- function() {
  cut_historicos_l$codigo_comuna_historico
}
