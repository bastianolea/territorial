# Conteo de comunas disponibles, indicando las faltantes

Revisa un vector o una tabla de datos (asumiendo la columna
`nombre_comuna`, o indicando una columna que contenga nombres de
comunas) e indica el conteo de comunas únicas, y emite mensajes
dependiendo de esta cantidad: si es correcta (345 o 346), si es menor
(indicando las que faltan) o si es mayor (recomendando validar con
[`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)).

## Uso

``` r
contar_comunas(datos, variable = NULL, largo = 10)
```

## Argumentos

- datos:

  Tabla de datos con una columna de nombre de comunas, o vector de
  nombres de comunas

- variable:

  Columna del dataframe con los nombres de comunas (se pasa sin
  comillas, p.ej. `comuna`)

- largo:

  Si faltan comunas en los datos, enumera esta cantidad de comunas. Por
  defecto son 10, y el argumento se pasa a
  [`redactar_comunas()`](https://bastianolea.github.io/territorial/reference/redactar_comunas.md).

## Valor

Mensajes de conteo de comunas, y el valor del conteo.

## Detalles

Sirve para revisar rápidamente que los datos abarquen todos los
territorios del país, o indicar si faltan algunos.

## Ver también

[`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
y
[`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
para revisar y corregir los nombres de comunas, y
[`obtener_comunas()`](https://bastianolea.github.io/territorial/reference/obtener_comunas.md)
para obtener las comunas de una región.

## Ejemplos

``` r
territorios |>
  dplyr::slice_sample(n = 200) |>
  contar_comunas()
#> ℹ Cantidad de comunas únicas: 200
#> ✖ La cantidad de comunas es anómala: hay 200, pero deberían ser 346. Revísalas con `territorial::validar_comunas()`
#> → Las comunas faltantes son: Arica, Camarones, Alto Hospicio, Camiña, Colchane, Sierra Gorda, San Pedro de Atacama, María Elena, Copiapó, Alto del Carmen y 136 comunas más
```
