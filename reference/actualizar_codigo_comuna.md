# Actualizar códigos únicos territoriales comunales antiguos o desactualizados

Función que recibe códigos únicos territoriales desactualizados
(confirmar con
[`is_codigo_comuna_antiguo()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna_antiguo.md)),
y retorna las versiones actualizadas al 2017 (posterior a la creación de
la región de Ñuble). Se basa en la lista de códigos desactualizados
existente en
[cut_historicos](https://bastianolea.github.io/territorial/reference/cut_historicos.md).

## Uso

``` r
actualizar_codigo_comuna(codigo_comuna)
```

## Argumentos

- codigo_comuna:

  Códigos comunales en formato numérico

## Valor

Códigos comunales actualizados correspondientes a los desactualizados
entregados. Si los códigos entregados no son antiguos, se mantienen sin
cambios.

## Detalles

Para más información, revisa la viñeta:
[`vignette("codigos_unicos_territoriales", package = "territorial")`](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.md)

## Ver también

[`is_codigo_comuna_antiguo()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna_antiguo.md)
para detectar códigos desactualizados, y
[cut_historicos](https://bastianolea.github.io/territorial/reference/cut_historicos.md)
para la tabla de códigos históricos. Luego puedes usar
[`contextualizar()`](https://bastianolea.github.io/territorial/reference/contextualizar.md)
para agregar las demás variables territoriales.

## Ejemplos

``` r
actualizar_codigo_comuna(8408)
#> [1] 16204
```
