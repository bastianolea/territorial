test_that("validar comunas con nombre incorrecto", {
  expect_message(
    territorios |>
      head() |>
      dplyr::select(dplyr::ends_with("comuna")) |>
      dplyr::mutate(
        nombre_comuna = ifelse(
          nombre_comuna == "Arica",
          "Aricrack",
          nombre_comuna
        )
      ) |>
      confirmar_comunas() |>
      validar_comunas()
  ) |>
    suppressMessages()
})

test_that("validar códigos de comunas con código incorrecto", {
  expect_message(
    territorios |>
      head() |>
      dplyr::select(dplyr::ends_with("comuna")) |>
      dplyr::mutate(
        codigo_comuna = ifelse(codigo_comuna == 15101, 99999, codigo_comuna)
      ) |>
      confirmar_comunas() |>
      validar_codigos_comunas()
  ) |>
    suppressMessages()
})

test_that("confirmar comunas correctas", {
  expect_message(
    territorios |>
      confirmar_comunas(),
    regexp = "coinciden"
  ) |>
    suppressMessages()
})

test_that("confirmar comunas desde columnas con otros nombres", {
  expect_no_warning(
    territorios |>
      dplyr::rename(cut = codigo_comuna, comuna = nombre_comuna) |>
      confirmar_comunas(cut, comuna)
  ) |>
    suppressMessages()
})

test_that("detectar dos nombres de comuna reemplazados por otros textos", {
  nombre_comuna <- territorios$nombre_comuna
  nombre_comuna <- c(
    nombre_comuna[1:10],
    "Perro",
    "Gato",
    nombre_comuna[13:length(nombre_comuna)]
  )

  expect_message(
    territorios |>
      dplyr::mutate(nombre_comuna = .env$nombre_comuna) |>
      confirmar_comunas(),
    regexp = "2 comunas discrepantes"
  ) |>
    suppressMessages()
})

test_that("detectar un nombre de comuna reemplazado por otro nombre", {
  nombre_comuna <- territorios$nombre_comuna
  nombre_comuna <- c(
    nombre_comuna[1:10],
    "Gato",
    nombre_comuna[12:length(nombre_comuna)]
  )

  expect_message(
    territorios |>
      dplyr::mutate(nombre_comuna = .env$nombre_comuna) |>
      confirmar_comunas(),
    regexp = "1 comuna discrepante"
  ) |>
    suppressMessages()
})

test_that("detectar un nombre de comuna faltante (NA)", {
  nombre_comuna <- territorios$nombre_comuna
  nombre_comuna <- c(
    nombre_comuna[1:10],
    NA,
    nombre_comuna[12:length(nombre_comuna)]
  )

  expect_message(
    territorios |>
      dplyr::mutate(nombre_comuna = .env$nombre_comuna) |>
      confirmar_comunas(),
    regexp = "NA \\(1405\\)"
  ) |>
    suppressMessages()
})

test_that("detectar un código de comuna faltante (NA)", {
  codigo_comuna <- territorios$codigo_comuna
  codigo_comuna <- c(
    codigo_comuna[1:10],
    NA,
    codigo_comuna[12:length(codigo_comuna)]
  )

  expect_message(
    territorios |>
      dplyr::mutate(codigo_comuna = .env$codigo_comuna) |>
      confirmar_comunas(),
    regexp = "Pica \\(NA\\)"
  ) |>
    suppressMessages()
})

test_that("confirmar comunas con columnas que no existen da error", {
  expect_error(
    territorios |>
      confirmar_comunas(cut, nombre_comuna)
  )

  expect_error(
    territorios |>
      confirmar_comunas(codigo_comuna, comuna)
  )

  expect_error(
    territorios |>
      dplyr::rename(nombres = nombre_comuna) |>
      confirmar_comunas()
  )
})

test_that("confirmar comunas desde un vector o una lista da error", {
  expect_error(
    territorios$codigo_comuna |>
      confirmar_comunas()
  )

  expect_error(
    list(territorios$codigo_comuna, territorios$nombre_comuna) |>
      confirmar_comunas()
  )
})
