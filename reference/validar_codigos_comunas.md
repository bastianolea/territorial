# Validación de calidad de códigos únicos territoriales de comunas de Chile

Esta función recibe una variable con códigos únicos territoriales de
comunas de un dataframe, o un vector con códigos de comunas, y retorna
una evaluación de su calidad. Cada código se clasifica como válido
(existe en
[territorios](https://bastianolea.github.io/territorial/reference/territorios.md)),
antiguo o desactualizado (corresponde a un código histórico en
[cut_historicos](https://bastianolea.github.io/territorial/reference/cut_historicos.md))
o inválido (no corresponde a ningún código conocido, incluidos los
`NA`).

## Uso

``` r
validar_codigos_comunas(datos, variable = NULL)
```

## Argumentos

- datos:

  Dataframe con una columna de códigos de comunas, o vector de códigos
  de comunas

- variable:

  Columna del dataframe con los códigos de comunas (se pasa sin
  comillas, p.ej. `codigo_comuna`)

## Valor

Dataframe o vector intacto pero en modo invisible, con mensajes de
diagnóstico si se encuentran problemas de calidad

## Detalles

Funciona tanto con un dataframe (si la columna se llama `codigo_comuna`
no es necesario especificarla), o un vector que contenga los códigos de
comunas a evaluar. La función solamente retorna avisos cuando existan
problemas, y retorna los datos de manera invisible. Para más información
sobre los códigos únicos territoriales, revisa la viñeta
[`vignette("codigos_unicos_territoriales", package = "territorial")`](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.md)

## Ver también

[`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
para validar nombres de comunas,
[`is_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna.md)
e
[`is_codigo_comuna_antiguo()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna_antiguo.md)
para evaluar códigos individualmente, y
[`actualizar_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/actualizar_codigo_comuna.md)
para corregir códigos desactualizados.

## Ejemplos

``` r
validar_codigos_comunas(c(1101, 1102, 8408, 999, NA))
#> ✔ De los 5 códigos comunales, 1 es válido: 1101.
#> ! De los 5 códigos comunales, 2 son antiguos o desactualizados: 1102 y 8408.
#> Usa `territorial::actualizar_codigo_comuna()` para corregirlos.
#> ! De los 5 códigos comunales, 2 no son válidos: 999, y valores NA.
#> Si tienes nombres de comuna, usa `territorial::validar_comunas()` y luego `territorial::as_codigo_comuna()` para generar códigos de comunas.

territorial::territorios |> validar_codigos_comunas(codigo_comuna)
#> ✔ De los 346 códigos comunales, 346 son válidos: 15101, 15102, 15201, 15202, 1101, 1107 y 340 comunas más.

# si ya existe una columna `codigo_comuna`, puede omitirse el argumento
territorial::territorios |> validar_codigos_comunas()
#> ✔ De los 346 códigos comunales, 346 son válidos: 15101, 15102, 15201, 15202, 1101, 1107 y 340 comunas más.
```
