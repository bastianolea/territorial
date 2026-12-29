#' Actualizar códigos únicos territoriales comunales antiguos o desactualizados
#'
#' Función que recibe códigos únicos territoriales desactualizados (confirmar con [territorial::is_codigo_comuna_antiguo()]), y retorna las versiones actualizadas al 2017 (posterior a la creación de la región de Ñuble). Se basa en la lista de códigos desactualizados existente en [territorial::cut_historicos].
#'
#' Para más información, revisa la viñeta:
#' \code{vignette("codigos_unicos_territoriales", package = "territorial")}
#'
#' @param codigo_comuna Códigos comunales en formato numérico
#'
#' @returns Códigos comunales actualizados correspondientes a los desactualizados entregados. Si los códigos entregados no son antiguos, se mantienen sin cambios.
#' @seealso [is_codigo_comuna_antiguo()] para detectar códigos desactualizados, y [cut_historicos] para la tabla de códigos históricos. Luego puedes usar [contextualizar()] para agregar las demás variables territoriales.
#' @export
#'
#' @examples
#' actualizar_codigo_comuna(8408)
#'
actualizar_codigo_comuna <- function(codigo_comuna) {
  # codigo_comuna <- sample(cut_historicos_l$codigo_comuna_historico, 4)

  # codigo_comuna <- c(sample(cut_historicos_l$codigo_comuna_historico, 4), codigos_comunas()[5:9])

  if (!all(is_codigo_comuna_antiguo(codigo_comuna))) {
    cli::cli_warn("Algunos códigos comunales no son antiguos!")
  }

  # identificar filas donde las comunas coinciden con códigos en tabla
  filas <- match(
    codigo_comuna,
    cut_historicos_l$codigo_comuna_historico
  )

  # extraer los valores de columna de códigos actuales a partir de las filas
  resultado <- cut_historicos_l$codigo_comuna_actual[filas]

  # si no se coincidieron (NA), volver a ubicar los originales
  originales <- codigo_comuna[which(is.na(resultado))]

  if (length(originales) > 0) {
    cli::cli_alert_info(
      "Los códigos territoriales que no fueron actualizados se devolverán tal cual"
    )

    # rellenar el resultado con los códigos entregados que no se coincidieron
    resultado[is.na(resultado)] <- originales
  }

  return(resultado)
}
