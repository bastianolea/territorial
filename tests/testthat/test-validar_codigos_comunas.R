test_that("validar códigos comunales válidos", {
  codigo_comuna <- codigos_comunas()[10:20]

  expect_message(
    validar_codigos_comunas(codigo_comuna),
    regexp = "11 son válidos"
  )
}) |>
  suppressMessages()

test_that("validar códigos comunales válidos y antiguos", {
  codigo_comuna <- c(codigos_comunas()[10:15], codigos_comunas_antiguos()[1:5])

  expect_message(
    validar_codigos_comunas(codigo_comuna),
    regexp = "son antiguos o desactualizados"
  )
}) |>
  suppressMessages()

test_that("validar códigos comunales válidos, antiguos e inválidos", {
  codigo_comuna <- c(
    codigos_comunas()[10:15],
    999,
    codigos_comunas_antiguos()[1:5]
  )

  expect_message(
    validar_codigos_comunas(codigo_comuna),
    regexp = "no es válido: 999"
  )
}) |>
  suppressMessages()

test_that("validar códigos comunales válidos, antiguos, inválidos y NA", {
  codigo_comuna <- c(
    codigos_comunas()[10:15],
    999,
    codigos_comunas_antiguos()[1:5],
    NA
  )

  expect_message(
    validar_codigos_comunas(codigo_comuna),
    regexp = "valores NA"
  )
}) |>
  suppressMessages()

test_that("validar código comunal inválido distinto de NA", {
  expect_message(
    validar_codigos_comunas(999),
    regexp = "1 no es válido: 999"
  )
}) |>
  suppressMessages()

test_that("validar solo NA no deja texto vacío", {
  expect_message(
    validar_codigos_comunas(c(NA, NA)),
    regexp = "no son válidos: valores NA"
  )
}) |>
  suppressMessages()

test_that("validar código comunal de tipo caracter advierte y evalúa", {
  expect_warning(
    expect_message(
      validar_codigos_comunas(c("1101", "1102")),
      regexp = "1 es válido: 1101"
    ),
    regexp = "no es de tipo numérico"
  )
}) |>
  suppressMessages()

test_that("validar códigos comunales devuelve el vector sin cambios e invisible", {
  codigo_comuna <- c(1101, 1102, 8408, 999, NA)

  expect_invisible(
    suppressMessages(validar_codigos_comunas(codigo_comuna))
  )

  expect_identical(
    suppressMessages(validar_codigos_comunas(codigo_comuna)),
    codigo_comuna
  )
}) |>
  suppressMessages()

test_that("validar códigos comunales caracter devuelve el vector original", {
  codigo_comuna <- c("1101", "1102")

  expect_identical(
    suppressWarnings(suppressMessages(validar_codigos_comunas(codigo_comuna))),
    codigo_comuna
  )
}) |>
  suppressMessages()

test_that("validar dataframe usa la columna codigo_comuna por defecto", {
  datos <- data.frame(codigo_comuna = c(1101, 999), nombre = c("a", "b"))

  expect_message(
    validar_codigos_comunas(datos),
    regexp = "no es válido: 999"
  )
}) |>
  suppressMessages()

test_that("validar dataframe con variable especificada", {
  datos <- data.frame(cod = c(1101, 8408), otra = c(1, 2))

  expect_message(
    validar_codigos_comunas(datos, cod),
    regexp = "antiguo"
  )
}) |>
  suppressMessages()

test_that("validar dataframe devuelve los datos sin cambios e invisible", {
  datos <- data.frame(codigo_comuna = c(1101, 8408, 999, NA))

  expect_invisible(
    suppressMessages(validar_codigos_comunas(datos))
  )

  expect_identical(
    suppressMessages(validar_codigos_comunas(datos)),
    datos
  )
}) |>
  suppressMessages()

test_that("validar tabla de territorios completa", {
  expect_message(
    validar_codigos_comunas(territorial::territorios, codigo_comuna),
    regexp = "346 son válidos"
  )
}) |>
  suppressMessages()

test_that("validar tabla agrupada devuelve los datos sin cambios", {
  datos <- data.frame(
    grupo = c("a", "a", "b"),
    codigo_comuna = c(1101, 8408, 1102)
  ) |>
    dplyr::group_by(grupo)

  expect_identical(
    suppressMessages(validar_codigos_comunas(datos)),
    datos
  )
}) |>
  suppressMessages()

test_that("validar dataframe con columna de caracter advierte", {
  datos <- data.frame(codigo_comuna = c("1101", "1102"))

  expect_warning(
    suppressMessages(validar_codigos_comunas(datos)),
    regexp = "no es de tipo numérico"
  )
})

test_that("validar dataframe sin la columna indicada da error", {
  datos <- data.frame(otra = c(1101, 1102))

  expect_error(
    validar_codigos_comunas(datos, codigo_comuna),
    regexp = "no existe"
  )
})

test_that("validar datos de tipo incompatible da error", {
  expect_error(
    validar_codigos_comunas(list(1101, 1102)),
    regexp = "incompatible"
  )
})
