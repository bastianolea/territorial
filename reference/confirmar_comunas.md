# Confirmar que códigos de comuna corresponden con nombres y viceversa

Compara una columna de códigos comunales con una columna de nombres de
comuna, y avisa si es que hay casos donde ambas no coinciden (el nombre
no tiene que ver con el código, o el código no corresponde al nombre).

## Uso

``` r
confirmar_comunas(datos, codigo_comuna = NULL, nombre_comuna = NULL)
```

## Argumentos

- datos:

  Tabla de datos con columnas de códigos y nombres de comunas (por
  defecto, `codigo_comuna` y `nombre_comuna`, respectivamente.

- codigo_comuna:

  Columna del dataframe con los códigos de comunas (por defecto,
  `codigo_comuna`)

- nombre_comuna:

  Columna del dataframe con los nombres de comunas (por defecto,
  `nombre_comuna`)

## Valor

Tabla de datos intacta, con mensajes de diagnóstico.

## Ver también

[`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
y
[`validar_codigos_comunas()`](https://bastianolea.github.io/territorial/reference/validar_codigos_comunas.md)
para revisar la calidad de los nombres y códigos, y
[`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
para corregirlos. También
[`contar_comunas()`](https://bastianolea.github.io/territorial/reference/contar_comunas.md)
para revisar si faltan comunas en los datos.

## Ejemplos

``` r
territorios |>
  confirmar_comunas()
#> ✔ Todas las comunas coinciden con sus códigos!

# ejemplo de un caso discrepante
tibble::tibble(
  codigo_comuna = c(13101, 13102, 13123),
  nombre_comuna = c("Santiago", "Futaleufú", "Providencia")
) |>
  confirmar_comunas()
#> ✖ Confirmación de comunas: se detectó 1 comuna discrepante con respecto a su código comunal: Futaleufú (13102)
#> ! Dependiendo de la confiabilidad de los datos, usar `territorial::limpiar_comunas()` y/o `territorial::validar_codigos_comunas()` para planificar su limpieza.
```
