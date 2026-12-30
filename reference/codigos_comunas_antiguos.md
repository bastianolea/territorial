# Códigos antiguos o históricos de comunas de Chile

Vector numérico que contiene los códigos únicos territoriales históricos
de las comunas de Chile, es decir, aquellos que han sido reemplazados
por un código vigente a través de los años. Estos códigos ya no
corresponden a una comuna vigente en la tabla
[territorios](https://bastianolea.github.io/territorial/reference/territorios.md),
por lo que conviene actualizarlos antes de usarlos en cruces o análisis.

## Uso

``` r
codigos_comunas_antiguos()
```

## Valor

Vector numérico con los códigos únicos territoriales antiguos o
históricos de comunas de Chile

## Detalles

Los códigos se obtienen desde la columna `codigo_comuna_historico` de la
tabla
[cut_historicos](https://bastianolea.github.io/territorial/reference/cut_historicos.md),
y cada uno puede convertirse a su código vigente con
[`actualizar_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/actualizar_codigo_comuna.md).

Para más información, revisa la viñeta:
[`vignette("codigos_unicos_territoriales", package = "territorial")`](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.md)

## Ver también

[`codigos_comunas()`](https://bastianolea.github.io/territorial/reference/codigos_comunas.md)
para el vector con los códigos vigentes,
[`is_codigo_comuna_antiguo()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna_antiguo.md)
para verificar si un código es antiguo, y
[`actualizar_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/actualizar_codigo_comuna.md)
para convertir códigos antiguos a los vigentes.

## Ejemplos

``` r
codigos_comunas_antiguos()
#>  [1]  1102  1103  1104  1105  1106  1201  1202  1301  1302  5106  5108  5505
#> [13]  5507  8401  8402  8403  8404  8405  8406  8407  8408  8409  8410  8411
#> [25]  8412  8413  8414  8415  8416  8417  8418  8419  8420  8421 10501 10502
#> [37] 10503 10504 10505 10506 10507 10508 10509 10510 10511 10512
```
