# Registro de cambios

## territorial 0.9.21 (2026/12/30)

- Nueva función:
  [`confirmar_comunas()`](https://bastianolea.github.io/territorial/reference/confirmar_comunas.md),
  que compara una columna de códigos comunales con una columna de
  nombres de comuna y avisa si hay casos donde no coinciden. Sirve para
  validar la concordancia de ambas columnas, por si se sospecha que
  podrían venir valores aparentemente correctos pero que son
  comparativamente incorrectos.

## territorial 0.9.20 (2026/12/29)

- Mejoras: viñeta de códigos únicos territoriales
  ([`vignette("comunas_provincias_regiones")`](https://bastianolea.github.io/territorial/articles/comunas_provincias_regiones.md))
  para explicar el tema de los códigos únicos territoriales antiguos y
  cómo convertirlos/actualizarlos.
- Nueva función:
  [`validar_codigos_comunas()`](https://bastianolea.github.io/territorial/reference/validar_codigos_comunas.md),
  similar a
  [`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md),
  que emite mensajes indicando qué códigos tienen problemas y cómo
  resolverlos.
- Nueva función:
  [`codigos_comunas_antiguos()`](https://bastianolea.github.io/territorial/reference/codigos_comunas_antiguos.md),
  similar a
  [`codigos_comunas()`](https://bastianolea.github.io/territorial/reference/codigos_comunas.md),
  entrega un vector con los CUT desactualizados

## territorial 0.9.19 (2026/12/19)

- Mejoras: cambios de limpieza de textos en
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)

## territorial 0.9.18 (2026/12/09)

- Cambios menores: argumentos en singular para funciones `as_x()`

## territorial 0.9.17 (2026/11/27)

- Nuevas funciones:
  [`as_nombre_provincia()`](https://bastianolea.github.io/territorial/reference/as_nombre_provincia.md)
  y
  [`as_codigo_provincia()`](https://bastianolea.github.io/territorial/reference/as_codigo_provincia.md),
  análogas a sus pares para regiones de Chile.
- Nueva función:
  [`ubicar_provincias()`](https://bastianolea.github.io/territorial/reference/ubicar_provincias.md)
  sirve para saber en qué región se encuentra una provincia, ya sea por
  su nombre o su código.
- Mejoras:
  [`as_nombre_region()`](https://bastianolea.github.io/territorial/reference/as_nombre_region.md)
  ahora convierte los datos entrantes a numérico si es necesario.
- Cambios:
  [`as_nombre_region()`](https://bastianolea.github.io/territorial/reference/as_nombre_region.md)
  y
  [`as_codigo_region()`](https://bastianolea.github.io/territorial/reference/as_codigo_region.md)
  tienen argumentos en singular, para mantener coherencia en el paquete.

## territorial 0.9.16 (2026/11/26)

- Mejoras: Corrección de la comuna de *Ránquil*, que estaba sin tilde!
- Mejoras:
  [`territorial::territorios`](https://bastianolea.github.io/territorial/reference/territorios.md)
  ahora viene ordenado de norte a sur.
- Nueva función:
  [`provincias()`](https://bastianolea.github.io/territorial/reference/provincias.md)
  retorna todos los nombres de las provincias de Chile.
- Mejoras:
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  limpia mejor municipios con prefijos como “Ilustre Municipalidad” y
  similares.
- Mejoras:
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  y
  [`limpiar_regiones()`](https://bastianolea.github.io/territorial/reference/limpiar_regiones.md)
  evitan limpiar territorios que ya estaban correctos.

## territorial 0.9.15 (2026/11/23)

- Nueva función
  [`aplicacion()`](https://bastianolea.github.io/territorial/reference/aplicacion.md)
  que abre una aplicación Shiny para poder usar algunas de las funciones
  del paquete, como
  [`as_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/as_codigo_comuna.md)
  y
  [`as_nombre_comuna()`](https://bastianolea.github.io/territorial/reference/as_nombre_comuna.md).
  Puedes [probar la aplicación
  aquí](https://bastianolea.github.io/territorial/articles/aplicacion.html).
- Nueva viñeta *Comunas, provincias y regiones de Chile*,
  [`vignette("comunas_provincias_regiones")`](https://bastianolea.github.io/territorial/articles/comunas_provincias_regiones.md),
  con una tabla interactiva para explorar nombres de regiones y comunas
  con sus códigos al igual que en
  [`territorial::territorios`](https://bastianolea.github.io/territorial/reference/territorios.md).
- Se ocultaron algunas funciones internas que se usaban sólo en ejemplos
  o como parte del funcionamiento del paquete.

## territorial 0.9.14 (2026/11/18)

- Mejoras:
  [`contextualizar()`](https://bastianolea.github.io/territorial/reference/contextualizar.md)
  ahora asume `codigo_comuna` o `nombre_comuna`, cualquiera de las dos,
  si están presentes y no se especifica la variable a usar como base.

## territorial 0.9.13 (2026/11/12)

- Mejoras:
  [`contar_comunas()`](https://bastianolea.github.io/territorial/reference/contar_comunas.md)
  ahora entrega el número de conteo único de comunas en vez del
  dataframe.
- Mejoras:
  [`ubicar_comunas()`](https://bastianolea.github.io/territorial/reference/ubicar_comunas.md)
  ahora puede ubicar comunas en su provincia con el argumento
  `nivel = "provincia"`.
- Nueva función
  [`is_rural()`](https://bastianolea.github.io/territorial/reference/is_rural.md)
  para evaluar fácilmente si comunas son rurales.

## territorial 0.9.10 (2026/11/10)

- Preparación para envío a CRAN

## territorial 0.9.9 (2026/11/03)

- Nuevas funciones
  [`as_capital_regional()`](https://bastianolea.github.io/territorial/reference/as_capital_regional.md)
  e
  [`is_capital_regional()`](https://bastianolea.github.io/territorial/reference/is_capital_regional.md).
  Como sus nombres indican, la primera convierte regiones a las comunas
  que son su capital regional, y la segunda confirma si comunas
  corresponden a capitales regionales. Ambas funcionan tanto con códigos
  como con nombres.
- Mejoras:
  [`ubicar_comunas()`](https://bastianolea.github.io/territorial/reference/ubicar_comunas.md)
  y
  [`obtener_comunas()`](https://bastianolea.github.io/territorial/reference/obtener_comunas.md)
  ahora reciben también nombres de comunas y de regiones,
  respectivamente, además de códigos numéricos.

## territorial 0.9.8 (2026/11/03)

- Nueva función: pon a prueba tus conocimientos territoriales con un
  juego de preguntas! 🎉 Ejecuta la función
  [`trivia()`](https://bastianolea.github.io/territorial/reference/trivia.md)
  para iniciar una trivia interactiva sobre comunas y regiones de Chile,
  o [juega en el navegador
  aquí!](https://bastianolea.github.io/territorial/articles/trivia.html).
  Son 4 tipos de preguntas, y las alternativas se crean al azar con
  respuestas que buscan engañarte. A ver si logras sacar el puntaje
  máximo!
- Mejoras en
  [`agregar_macrozona()`](https://bastianolea.github.io/territorial/reference/agregar_macrozona.md):
  ahora también funciona con nombres de región (son convertidos a
  códigos de región con
  [`as_codigo_region()`](https://bastianolea.github.io/territorial/reference/as_codigo_region.md))
  y con *data frames* asumiendo la columna `codigo_region`.
- Mejoras en
  [`agregar_clasificacion()`](https://bastianolea.github.io/territorial/reference/agregar_clasificacion.md):
  ahora también funciona con *data frames* asumiendo la columna
  `codigo_comuna`.
- Nueva función
  [`is_codigo_region()`](https://bastianolea.github.io/territorial/reference/is_codigo_region.md),
  súper básica pero es para mantener concordancia con su hermana mayor
  [`is_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna.md).

## territorial 0.9.7 (2026/11/02)

- Nueva función
  [`capitales_regionales()`](https://bastianolea.github.io/territorial/reference/capitales_regionales.md),
  que contiene una tabla filtrada de
  [`territorial::territorios`](https://bastianolea.github.io/territorial/reference/territorios.md)
  con las 16 comunas que son capital regional en Chile.
- Documentación: se agregaron funciones relacionadas y recomendadas a la
  documentación de cada función del paquete, para ayudar a que
  encuentres lo que necesitas!

## territorial 0.9.6 (2026/10/27)

- Mejoras: funciones para convertir nombres a códigos y viceversa
  ([`as_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/as_codigo_comuna.md),
  [`as_nombre_region()`](https://bastianolea.github.io/territorial/reference/as_nombre_region.md),
  etc.) ahora arrojan *warnings* cuando existan valores que no puedan
  ser convertidos (antes simplemente entregaban los NA de manera
  silenciosa)
- Mejoras:
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  reconoce “Santiago Centro” como la comuna de Santiago.
- Mejores errores en
  [`contextualizar()`](https://bastianolea.github.io/territorial/reference/contextualizar.md)
  cuando los datos vienen con columnas distintas o insuficientes.

## territorial 0.9.5 (2026/10/23)

- Mejoras:
  [`redactar_region()`](https://bastianolea.github.io/territorial/reference/redactar_region.md)
  ahora funciona con columnas vector, como las generadas por
  [`ordenar_regiones()`](https://bastianolea.github.io/territorial/reference/ordenar_regiones.md)
- Modificados los mensajes a lo largo de todo el paquete para entregar
  *warnings* cuando corresponda, y alertas cuando no sea tan relevante.

## territorial 0.9.4 (2026/10/08)

- Nueva tabla de datos, `cut_historicos`, que contiene la equivalencia
  de todos los [códigos únicos
  territoriales](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.html)
  con sus versiones antiguas y desactualizadas en 2017, 2010 y 2004.
- Nueva función
  [`actualizar_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/actualizar_codigo_comuna.md),
  que recibe códigos territoriales desactualizados o antiguos, por
  ejemplo los de comunas que ahora forman parte de Ñuble (como Coihueco,
  que antes era CUT 8405 y parte de la región del Biobío), y entrega los
  códigos actuales y vigentes (que en el ejemplo de Coihueco sería
  16302).
- Nueva función
  [`is_codigo_comuna_antiguo()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna_antiguo.md)
  para confirmar si un CUT es antiguo y por consiguiente desactualizado.
- Nueva función súper simple,
  [`codigos_comunas()`](https://bastianolea.github.io/territorial/reference/codigos_comunas.md),
  hermana de
  [`comunas()`](https://bastianolea.github.io/territorial/reference/comunas.md)
  y
  [`regiones()`](https://bastianolea.github.io/territorial/reference/regiones.md),
  que es un vector con todos los códigos de comunas válidos.

## territorial 0.9.3 (2026/10/08)

- Mejora de tests para que sean más legibles, uso de
  [`anyNA()`](https://rdrr.io/r/base/NA.html) en lugar de
  `any(is.na())`, `&&` en lugar de `&`, y mejora en descripción del
  paquete (todas mejoras gracias a comentarios de [Maëlle
  Salmon](https://masalmon.eu)!)

## territorial 0.9.2 (2026/10/07)

- Corrección de problema con
  [`acortar_regiones()`](https://bastianolea.github.io/territorial/reference/acortar_regiones.md):
  ahora funciona con tablas de datos asumiendo que existe la columna
  `nombre_region`, y mejoras en funcionalidad de acortar nombres.
- Corrección de error en
  [`acortar_regiones()`](https://bastianolea.github.io/territorial/reference/acortar_regiones.md),
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  y
  [`limpiar_regiones()`](https://bastianolea.github.io/territorial/reference/limpiar_regiones.md)
  al recibir columnas o vectores de tipo factor (por ejemplo, tras usar
  [`ordenar_regiones()`](https://bastianolea.github.io/territorial/reference/ordenar_regiones.md)).
  Ahora se convierten correctamente a texto, advirtiendo que se perderá
  el orden de los niveles del factor.

## territorial 0.9.1 (2026/08/18)

- Nueva función
  [`obtener_comunas()`](https://bastianolea.github.io/territorial/reference/obtener_comunas.md)
  para recibir las comunas que forman parte de una o más regiones
- Mejoras en mensajes de algunas funciones
- Más contenido en la [viñeta
  principal](https://bastianolea.github.io/territorial/articles/territorial.html)
  del paquete

## territorial 0.9 (2026/08/16)

- Nueva función
  [`limpiar_regiones()`](https://bastianolea.github.io/territorial/reference/limpiar_regiones.md),
  que funciona igual a
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  pero para las regiones de Chile, en versiones largas o cortas
- Mejoras significativas en
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  y
  [`limpiar_regiones()`](https://bastianolea.github.io/territorial/reference/limpiar_regiones.md)
  al elegir entre nombres muy sucios que se parecen a varioas
  comunas/regiones válidas
- Pruebas de funcionamiento mucho más estrictas para
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  y
  [`limpiar_regiones()`](https://bastianolea.github.io/territorial/reference/limpiar_regiones.md)
  usando [el paquete `{messy}` para ensuciar los
  datos](https://nrennie.rbind.io/messy/) en distintos niveles: eliminar
  e insertar caracteres al azar, etc.
- Mejora de limpieza en
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  para eliminar “Ilustre Municipalidad” y textos similares en nombres de
  comunas
- Mejoras en
  [`agregar_macrozona()`](https://bastianolea.github.io/territorial/reference/agregar_macrozona.md)
  y en tests de
  [`agregar_macrozona()`](https://bastianolea.github.io/territorial/reference/agregar_macrozona.md),
  [`ubicar_comunas()`](https://bastianolea.github.io/territorial/reference/ubicar_comunas.md)
  y
  [`redactar_region()`](https://bastianolea.github.io/territorial/reference/redactar_region.md)

## territorial 0.8.13 (2026/08/14)

- Mejoras en
  [`preposicion_region()`](https://bastianolea.github.io/territorial/reference/preposicion_region.md)
  para formas alternativas de escribir regiones
- Mejoras en viñetas
- Menos mensajes irrelevantes en
  [`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md).

## territorial 0.8.12 (2026/08/12)

- Nueva función
  [`contar_comunas()`](https://bastianolea.github.io/territorial/reference/contar_comunas.md)
  para revisar rápidamente si faltan comunas en una tabla de datos o
  vector, o confirmar que estén todas.
- Menos mensajes irrelevantes en
  [`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md).
- Se eliminan `poblacion_proyeccion` y `agregar_poblacion()` porque se
  traspasan al [nuevo paquete `{poblador}` especializado en datos de
  población de Chile.](https://bastianolea.github.io/poblador/)

## territorial 0.8.11 (2026/08/11)

- Nueva función
  [`buscar_comuna()`](https://bastianolea.github.io/territorial/reference/buscar_comuna.md),
  que facilita la búsqueda de comunas por texto parcial o inexacto en
  cualquier tabla de datos, o por defecto en
  [`territorial::territorios`](https://bastianolea.github.io/territorial/reference/territorios.md).
- Agregados ejemplos a
  [`as_nombre_comuna()`](https://bastianolea.github.io/territorial/reference/as_nombre_comuna.md)
  y
  [`as_nombre_region()`](https://bastianolea.github.io/territorial/reference/as_nombre_region.md),
  gracias a `pkgcheck::pkgcheck()`

## territorial 0.8.9.2 (2026/08/06)

- Corrección de función
  [`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
  para arrojar error en caso de recibir listas
- Corrección de comuna mal escrita! Qué bochorno
- Nuevos tests para
  [`comunas()`](https://bastianolea.github.io/territorial/reference/comunas.md),
  para evitar nuevos bochornos
- Más tests para
  [`agregar_macrozona()`](https://bastianolea.github.io/territorial/reference/agregar_macrozona.md)
  y
  [`acortar_regiones()`](https://bastianolea.github.io/territorial/reference/acortar_regiones.md)

## territorial 0.8.9 (2026/07/30)

- Las funciones
  [`contextualizar()`](https://bastianolea.github.io/territorial/reference/contextualizar.md),
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md),
  [`validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
  y
  [`validar_regiones()`](https://bastianolea.github.io/territorial/reference/validar_regiones.md)
  ahora son más flexibles: se pueden usar sin especificar ningún
  argumento y asumirán que queremos validar las columnas `nombre_comuna`
  o `nombre_region` respectivamente, entregando mejores avisos y
  errores.
- Nuevos tests para confirmar que
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  funciona bien.
- Nuevo argumento para
  [`ordenar_regiones()`](https://bastianolea.github.io/territorial/reference/ordenar_regiones.md)
  en orden inverso, útil para algunas visualizaciones de datos.

## territorial 0.8.7 (2026/07/10)

- Tabla de datos con población comunal proyectada (2002-2035), base
  Censo 2017: `territorial::poblacion_proyeccion` (Nota: función
  removida y trasladada [al paquete
  `{poblador}`)](https://bastianolea.github.io/poblador/)
- Función para agregar población comunal a comunas:
  `territorial::agregar_poblacion()`

## territorial 0.8.6 (2026/07/08)

- Nueva función
  [`as_nombre_region()`](https://bastianolea.github.io/territorial/reference/as_nombre_region.md)
  para convertir códigos de región (del 1 al 16) a nombres de región, y
  [`as_codigo_region()`](https://bastianolea.github.io/territorial/reference/as_codigo_region.md)
  para convertir nombres de región a códigos de región.
- Mejora en
  [`limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
  para casos de comunas con nombres que contienen sólo números

## territorial 0.8.5 (2026/07/06)

- Funciones
  [`agregar_macrozona()`](https://bastianolea.github.io/territorial/reference/agregar_macrozona.md)
  y
  [`agregar_clasificacion()`](https://bastianolea.github.io/territorial/reference/agregar_clasificacion.md)
  ahora entregan sus resultados en factores ordenados (para poder
  ordenar de norte a sur, o para tener las clasificaciones en orden).

## territorial 0.8.4 (2026/07/03)

- Nueva función
  [`agregar_macrozona()`](https://bastianolea.github.io/territorial/reference/agregar_macrozona.md)
  para clasificar regiones de Chile, incluyendo 4 tipos de macrozonas
- Nueva función
  [`acortar_regiones()`](https://bastianolea.github.io/territorial/reference/acortar_regiones.md)
  para acortar el nombre de las regiones de Chile

## territorial 0.8.3 (2026/07/02)

- Mejores avisos y errores en
  [`territorial::is_nombre_comuna()`](https://bastianolea.github.io/territorial/reference/is_nombre_comuna.md),
  [`territorial::as_nombre_comuna()`](https://bastianolea.github.io/territorial/reference/as_nombre_comuna.md),
  [`territorial::is_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/is_codigo_comuna.md)
  y
  [`territorial::as_codigo_comuna()`](https://bastianolea.github.io/territorial/reference/as_codigo_comuna.md)

## territorial 0.8.2 (2026/07/01)

- Se agregan pasos para limpiar casos especiales en
  [`territorial::limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
- Nuevos artículos con casos de uso
- Viñetas con explicaciones de conceptos

## territorial 0.8.0

- Nueva función
  [`territorial::ubicar_localidades()`](https://bastianolea.github.io/territorial/reference/ubicar_localidades.md)
- Mejoras en funciones
  [`territorial::validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
  y
  [`territorial::validar_regiones()`](https://bastianolea.github.io/territorial/reference/validar_regiones.md)

## territorial 0.7.7

- Mejoras en documentación de funciones
- Nuevas viñetas
- Corrección de lista de comunas
- Mejoras en pruebas unitarias
- Mejoras en documentación de funciones

## territorial 0.7.0

- Nueva función
  [`territorial::limpiar_comunas()`](https://bastianolea.github.io/territorial/reference/limpiar_comunas.md)
- Mejoras en pruebas unitarias

## territorial 0.4.0

- Nueva función
  [`territorial::validar_comunas()`](https://bastianolea.github.io/territorial/reference/validar_comunas.md)
- Nueva función
  [`territorial::abreviar_comunas()`](https://bastianolea.github.io/territorial/reference/abreviar_comunas.md)
- Nueva función
  [`territorial::ubicar_comunas()`](https://bastianolea.github.io/territorial/reference/ubicar_comunas.md)

## territorial 0.2.0

- Nuevas funciones `territorial::articulo_region()` y
  [`territorial::redactar_region()`](https://bastianolea.github.io/territorial/reference/redactar_region.md)
