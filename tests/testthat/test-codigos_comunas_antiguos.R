test_that("códigos comunales antiguos son numéricos y únicos", {
  expect_type(codigos_comunas_antiguos(), "double")
  expect_false(anyDuplicated(codigos_comunas_antiguos()) > 0)
})

test_that("códigos comunales antiguos no coinciden con los vigentes", {
  expect_length(intersect(codigos_comunas_antiguos(), codigos_comunas()), 0)
})
