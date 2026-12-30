# Códigos Únicos Territoriales

``` r

library(territorial)
library(dplyr)
```

El Ministerio del Interior de Chile es el organismo encargado de
establecer la división política administrativa de Chile, y entre otras
tareas, esto implica la sistematización de una codificación única para
reconocer las regiones, provincias y comunas del país. La última
actualización fue en 2018, al incluirse la región de Ñuble.

Los códigos únicos territoriales son números que identifican de manera
única a las regiones, provincias y comunas de Chile. Son especialmente
útiles para poder trabajar con datos territoriales sin tener que estar
filtrando constantemente por nombres, que pueden ser largos, difíciles
de escirbir, o derechamente incorrectos. Por eso, al trabajar con datos
se prefiere operar sobre los códigos únicos territoriales para eliminar
posibilidades de error.

El paquete `territorial` incluye la tabla de datos `territorios`, que
presenta los códigos únicos territoriales de regiones, provincias y
comunas, junto a sus nombres oficiales.

## Regiones

Las **regiones** se identifican con un código entre 1 y 16, siendo 1
Tarapacá, 16 Ñuble, y 13 la Región Metropolitana. Dentro de las
funciones y tablas de datos del paquete `territorial`, el código
regional se identifica como `codigo_region`.

``` r

territorial::territorios |> 
  select(ends_with("region")) |> 
  distinct() |> 
  print(n = Inf)
```

    # A tibble: 16 × 2
       codigo_region nombre_region
               <dbl> <chr>
     1            15 Arica y Parinacota
     2             1 Tarapacá
     3             2 Antofagasta
     4             3 Atacama
     5             4 Coquimbo
     6             5 Valparaíso
     7            13 Metropolitana de Santiago
     8             6 Libertador General Bernardo O'Higgins
     9             7 Maule
    10            16 Ñuble
    11             8 Biobío
    12             9 La Araucanía
    13            14 Los Ríos
    14            10 Los Lagos
    15            11 Aysén del General Carlos Ibáñez del Campo
    16            12 Magallanes y de la Antártica Chilena     

## Provincias

Las **provincias** toman el código de la región a la que pertenecen, y
le agregan un dígito al final. Por ejemplo, en la Región Metropolitana
(región de código 13) existen 6 provincias, siendo la provincia de
Santiago la de código 131 (región 13, provincia 1), la provincia
Cordillera código 132 (región 13, provincia 2), etc.

``` r

territorial::territorios |> 
  filter(codigo_region == 13) |> 
  select(ends_with("provincia")) |> 
  distinct()
```

    # A tibble: 6 × 2
      codigo_provincia nombre_provincia
                 <dbl> <chr>
    1              131 Santiago
    2              132 Cordillera
    3              133 Chacabuco
    4              134 Maipo
    5              135 Melipilla
    6              136 Talagante       

## Comunas

Las **comunas** de Chile poseen códigos únicos territoriales que van del
1101 (región 1, provincia 1, comuna `01`, correspondiente a *Iquique*)
al 16305 (región 15, provincia 3, comuna `05`, comuna de *San Nicolás*).
Por ejemplo, las comunas de la región de Tarapacá son:

``` r

territorial::territorios |> 
  filter(nombre_region == "Tarapacá") |> 
  select(ends_with("comuna"), ends_with("provincia"))
```

    # A tibble: 7 × 4
      codigo_comuna nombre_comuna codigo_provincia nombre_provincia
              <dbl> <chr>                    <dbl> <chr>
    1          1101 Iquique                     11 Iquique
    2          1107 Alto Hospicio               11 Iquique
    3          1401 Pozo Almonte                14 Tamarugal
    4          1402 Camiña                      14 Tamarugal
    5          1403 Colchane                    14 Tamarugal
    6          1404 Huara                       14 Tamarugal
    7          1405 Pica                        14 Tamarugal       

Algunas fuentes anteponen ceros a los códigos únicos territoriales, pero
a lo largo del paquete `territorial` los CUT se tratan como números, por
lo que carecen de un cero al inicio.

Puedes confirmar si el código único territorial de una comuna es válido
con la función
[`is_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna.md):

``` r

is_codigo_comuna(1101)
```

    [1] TRUE

Puedes obtener un vector de todos los códigos únicos territoriales de
comunas con la función
[`codigos_comunas()`](https://bastianolea.github.io/territorial/reference/codigos_comunas.md).

## Códigos Únicos Territoriales obsoletos

A medida que se han ido creando regiones, provincias y comunas nuevas,
éstas adquieren nuevos códigos únicos territoriales (CUT), dejando CUT
desactualizados. Es posible entonces que encuentres comunas o provincias
con CUT antiguos, que no van a coincidir con los vigentes.

Por ejemplo, con la **creación de la región de Ñuble** en 2017, la
región pasó de tener el CUT 8 (por ser parte de Biobío) a tener el CUT
16 (de la nueva región de Ñuble). Por consiguiente, las comunas de la
región de Ñuble también cambiaron su CUT: la comuna de San Carlos tenía
el CUT 8416 en 2010, pero actualmente tiene el CUT 16301.

Otro ejemplo podrían ser las comunas de la actual **provincia de Marga
Marga**, creada en 2009, que hizo que varias comunas de la región de
Valparaíso cambiaran su CUT: por ejemplo, Olmué pasó de ser 5507 a ser
5803.

Puedes ver una lista de comunas que han cambiado sus códigos únicos
territoriales con la tabla
[`territorial::cut_historicos`](https://bastianolea.github.io/territorial/reference/cut_historicos.md):

``` r

cut_historicos |> 
  select(nombre_comuna, codigo_comuna_2017, codigo_comuna_2004) |> 
  filter(codigo_comuna_2017 != codigo_comuna_2004)
```

    # A tibble: 46 × 3
       nombre_comuna codigo_comuna_2017 codigo_comuna_2004
       <chr>                      <dbl>              <dbl>
     1 Trehuaco                   16207               8420
     2 San Nicolás                16305               8419
     3 San Fabián                 16304               8417
     4 Ranquil                    16206               8415
     5 Quirihue                   16201               8414
     6 Portezuelo                 16205               8412
     7 Pinto                      16106               8411
     8 Ñiquén                     16303               8409
     9 Ninhue                     16204               8408
    10 Coihueco                   16302               8405
    # ℹ 36 more rows

### Actualizar códigos únicos territoriales antiguos

Creemos un *dataframe* con los dos ejemplos anteriores de comunas con
códigos únicos territoriales antiguos:

``` r

comunas <- tribble(
  ~nombre_comuna, ~codigo_comuna,
  "San Carlos",    8416,
  "Olmué",         5507
)
```

Ahora revisemos si los códigos únicos territoriales están dentro de los
actualmente válidos:

``` r

comunas |> 
  mutate(valido = is_codigo_comuna(codigo_comuna))
```

    # A tibble: 2 × 3
      nombre_comuna codigo_comuna valido
      <chr>                 <dbl> <lgl>
    1 San Carlos             8416 FALSE
    2 Olmué                  5507 FALSE 

La función
[`is_codigo_comuna_antiguo()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna_antiguo.md)
nos confirma que efectivamente son códigos comunales desactualizados:

``` r

comunas |> 
  mutate(antiguo = is_codigo_comuna_antiguo(codigo_comuna))
```

    # A tibble: 2 × 3
      nombre_comuna codigo_comuna antiguo
      <chr>                 <dbl> <lgl>
    1 San Carlos             8416 TRUE
    2 Olmué                  5507 TRUE   

En estos casos, podemos usar
[`actualizar_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/actualizar_codigo_comuna.md)
para aplicar la corrección automática:

``` r

comunas |> 
  rename(codigo_comuna_antiguo = codigo_comuna) |> 
  mutate(codigo_comuna_actual = actualizar_codigo_comuna(codigo_comuna_antiguo))
```

    # A tibble: 2 × 3
      nombre_comuna codigo_comuna_antiguo codigo_comuna_actual
      <chr>                         <dbl>                <dbl>
    1 San Carlos                     8416                16301
    2 Olmué                          5507                 5803

## Referencias

- [Decreto Exento N° 1.115 del Ministerio del Interior y Seguridad
  Pública que actualiza los códigos
  territoriales](https://www.subdere.gov.cl/sites/default/files/documentos/DTO-1115-SEPT_2018.pdf)
- [Subdere: Códigos Únicos Territoriales - Actualizado al
  2018](https://www.subdere.gov.cl/documentacion/c%C3%B3digos-%C3%BAnicos-territoriales-actualizados-al-06-de-septiembre-2018)
- [Gobierno digital: plataforma
  Codificador](https://codificador.digital.gob.cl/codificaciones-del-estado/codigos-unicos-territoriales)
