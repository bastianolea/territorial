# Evaluar si un código único territorial comunal es antiguo o desactualizado

A partir de un vector de códigos únicos territoriales de comunas,
retorna TRUE o FALSE si corresponde con la lista de códigos
desactualizados existente en
[cut_historicos](https://bastianolea.github.io/territorial/reference/cut_historicos.md).

## Uso

``` r
is_codigo_comuna_antiguo(codigo_comuna)
```

## Argumentos

- codigo_comuna:

  Códigos comunales en formato numérico

## Valor

Retorna TRUE o FALSE si es o no es un código único territorial antiguo
(ver
[cut_historicos](https://bastianolea.github.io/territorial/reference/cut_historicos.md))

## Detalles

Para más información, revisa la viñeta:
[`vignette("codigos_unicos_territoriales", package = "territorial")`](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.md)

## Ver también

[`codigos_comunas_antiguos()`](https://bastianolea.github.io/territorial/reference/codigos_comunas_antiguos.md)
para un vector con los códigos antiguos,
[`actualizar_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/actualizar_codigo_comuna.md)
para convertir códigos antiguos a los vigentes, e
[`is_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna.md)
para verificar si un código es válido.

## Ejemplos

``` r
is_codigo_comuna_antiguo(8408)
#> [1] TRUE
```
