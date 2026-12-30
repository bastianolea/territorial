# territorial 0.9.21 (2026/12/30)
- Nueva función: `confirmar_comunas()`, que compara una columna de códigos comunales con una columna de nombres de comuna y avisa si hay casos donde no coinciden. Sirve para validar la concordancia de ambas columnas, por si se sospecha que podrían venir valores aparentemente correctos pero que son comparativamente incorrectos.

# territorial 0.9.20 (2026/12/29)
- Mejoras: viñeta de códigos únicos territoriales (`vignette("comunas_provincias_regiones")`) para explicar el tema de los códigos únicos territoriales antiguos y cómo convertirlos/actualizarlos.
- Nueva función: `validar_codigos_comunas()`, similar a `validar_comunas()`, que emite mensajes indicando qué códigos tienen problemas y cómo resolverlos.
- Nueva función: `codigos_comunas_antiguos()`, similar a `codigos_comunas()`, entrega un vector con los CUT desactualizados

# territorial 0.9.19 (2026/12/19)
- Mejoras: cambios de limpieza de textos en `limpiar_comunas()`

# territorial 0.9.18 (2026/12/09)
- Cambios menores: argumentos en singular para funciones `as_x()`

# territorial 0.9.17 (2026/11/27)
- Nuevas funciones: `as_nombre_provincia()` y `as_codigo_provincia()`, análogas a sus pares para regiones de Chile.
- Nueva función: `ubicar_provincias()` sirve para saber en qué región se encuentra una provincia, ya sea por su nombre o su código.
- Mejoras: `as_nombre_region()` ahora convierte los datos entrantes a numérico si es necesario.
- Cambios: `as_nombre_region()` y `as_codigo_region()` tienen argumentos en singular, para mantener coherencia en el paquete.

# territorial 0.9.16 (2026/11/26)
- Mejoras: Corrección de la comuna de _Ránquil_, que estaba sin tilde!
- Mejoras: `territorial::territorios` ahora viene ordenado de norte a sur.
- Nueva función: `provincias()` retorna todos los nombres de las provincias de Chile.
- Mejoras: `limpiar_comunas()` limpia mejor municipios con prefijos como "Ilustre Municipalidad" y similares.
- Mejoras: `limpiar_comunas()` y `limpiar_regiones()` evitan limpiar territorios que ya estaban correctos.

# territorial 0.9.15 (2026/11/23)
- Nueva función `aplicacion()` que abre una aplicación Shiny para poder usar algunas de las funciones del paquete, como `as_codigo_comuna()` y `as_nombre_comuna()`. Puedes [probar la aplicación aquí](https://bastianolea.github.io/territorial/articles/aplicacion.html).
- Nueva viñeta _Comunas, provincias y regiones de Chile_, `vignette("comunas_provincias_regiones")`, con una tabla interactiva para explorar nombres de regiones y comunas con sus códigos al igual que en `territorial::territorios`.
- Se ocultaron algunas funciones internas que se usaban sólo en ejemplos o como parte del funcionamiento del paquete.

# territorial 0.9.14 (2026/11/18)
- Mejoras: `contextualizar()` ahora asume `codigo_comuna` o `nombre_comuna`, cualquiera de las dos, si están presentes y no se especifica la variable a usar como base.

# territorial 0.9.13 (2026/11/12)
- Mejoras: `contar_comunas()` ahora entrega el número de conteo único de comunas en vez del dataframe.
- Mejoras: `ubicar_comunas()` ahora puede ubicar comunas en su provincia con el argumento `nivel = "provincia"`.
- Nueva función `is_rural()` para evaluar fácilmente si comunas son rurales.

# territorial 0.9.10 (2026/11/10)
- Preparación para envío a CRAN

# territorial 0.9.9 (2026/11/03)
- Nuevas funciones `as_capital_regional()` e `is_capital_regional()`. Como sus nombres indican, la primera convierte regiones a las comunas que son su capital regional, y la segunda confirma si comunas corresponden a capitales regionales. Ambas funcionan tanto con códigos como con nombres.
- Mejoras: `ubicar_comunas()` y `obtener_comunas()` ahora reciben también nombres de comunas y de regiones, respectivamente, además de códigos numéricos.

# territorial 0.9.8 (2026/11/03)
- Nueva función: pon a prueba tus conocimientos territoriales con un juego de preguntas! 🎉 Ejecuta la función `trivia()` para iniciar una trivia interactiva sobre comunas y regiones de Chile, o [juega en el navegador aquí!](https://bastianolea.github.io/territorial/articles/trivia.html). Son 4 tipos de preguntas, y las alternativas se crean al azar con respuestas que buscan engañarte. A ver si logras sacar el puntaje máximo!
- Mejoras en `agregar_macrozona()`: ahora también funciona con nombres de región (son convertidos a códigos de región con `as_codigo_region()`) y con _data frames_ asumiendo la columna `codigo_region`.
- Mejoras en `agregar_clasificacion()`: ahora también funciona con _data frames_ asumiendo la columna `codigo_comuna`.
- Nueva función `is_codigo_region()`, súper básica pero es para mantener concordancia con su hermana mayor `is_codigo_comuna()`.

# territorial 0.9.7 (2026/11/02)
- Nueva función `capitales_regionales()`, que contiene una tabla filtrada de `territorial::territorios` con las 16 comunas que son capital regional en Chile.
- Documentación: se agregaron funciones relacionadas y recomendadas a la documentación de cada función del paquete, para ayudar a que encuentres lo que necesitas!

# territorial 0.9.6 (2026/10/27)
- Mejoras: funciones para convertir nombres a códigos y viceversa (`as_codigo_comuna()`, `as_nombre_region()`, etc.) ahora arrojan _warnings_ cuando existan valores que no puedan ser convertidos (antes simplemente entregaban los NA de manera silenciosa)
- Mejoras: `limpiar_comunas()` reconoce "Santiago Centro" como la comuna de Santiago.
- Mejores errores en `contextualizar()` cuando los datos vienen con columnas distintas o insuficientes.

# territorial 0.9.5 (2026/10/23)
- Mejoras: `redactar_region()` ahora funciona con columnas vector, como las generadas por `ordenar_regiones()`
- Modificados los mensajes a lo largo de todo el paquete para entregar _warnings_ cuando corresponda, y alertas cuando no sea tan relevante.

# territorial 0.9.4 (2026/10/08)
- Nueva tabla de datos, `cut_historicos`, que contiene la equivalencia de todos los [códigos únicos territoriales](https://bastianolea.github.io/territorial/articles/codigos_unicos_territoriales.html) con sus versiones antiguas y desactualizadas en 2017, 2010 y 2004.
- Nueva función `actualizar_codigo_comuna()`, que recibe códigos territoriales desactualizados o antiguos, por ejemplo los de comunas que ahora forman parte de Ñuble (como Coihueco, que antes era CUT 8405 y parte de la región del Biobío), y entrega los códigos actuales y vigentes (que en el ejemplo de Coihueco sería 16302).
- Nueva función `is_codigo_comuna_antiguo()` para confirmar si un CUT es antiguo y por consiguiente desactualizado.
- Nueva función súper simple, `codigos_comunas()`, hermana de `comunas()` y `regiones()`, que es un vector con todos los códigos de comunas válidos.

# territorial 0.9.3 (2026/10/08)
- Mejora de tests para que sean más legibles, uso de `anyNA()` en lugar de `any(is.na())`, `&&` en lugar de `&`, y mejora en descripción del paquete (todas mejoras gracias a comentarios de [Maëlle Salmon](https://masalmon.eu)!)

# territorial 0.9.2 (2026/10/07)
- Corrección de problema con `acortar_regiones()`: ahora funciona con tablas de datos asumiendo que existe la columna `nombre_region`, y mejoras en funcionalidad de acortar nombres.
- Corrección de error en `acortar_regiones()`, `limpiar_comunas()` y `limpiar_regiones()` al recibir columnas o vectores de tipo factor (por ejemplo, tras usar `ordenar_regiones()`). Ahora se convierten correctamente a texto, advirtiendo que se perderá el orden de los niveles del factor.

# territorial 0.9.1 (2026/08/18)
- Nueva función `obtener_comunas()` para recibir las comunas que forman parte de una o más regiones
- Mejoras en mensajes de algunas funciones
- Más contenido en la [viñeta principal](https://bastianolea.github.io/territorial/articles/territorial.html) del paquete

# territorial 0.9 (2026/08/16)
- Nueva función `limpiar_regiones()`, que funciona igual a `limpiar_comunas()` pero para las regiones de Chile, en versiones largas o cortas
- Mejoras significativas en `limpiar_comunas()` y `limpiar_regiones()` al elegir entre nombres muy sucios que se parecen a varioas comunas/regiones válidas
- Pruebas de funcionamiento mucho más estrictas para `limpiar_comunas()` y `limpiar_regiones()` usando [el paquete `{messy}` para ensuciar los datos](https://nrennie.rbind.io/messy/) en distintos niveles: eliminar e insertar caracteres al azar, etc.
- Mejora de limpieza en `limpiar_comunas()` para eliminar "Ilustre Municipalidad" y textos similares en nombres de comunas
- Mejoras en `agregar_macrozona()` y en tests de `agregar_macrozona()`, `ubicar_comunas()` y `redactar_region()`

# territorial 0.8.13 (2026/08/14)
- Mejoras en `preposicion_region()` para formas alternativas de escribir regiones
- Mejoras en viñetas
- Menos mensajes irrelevantes en `validar_comunas()`.

# territorial 0.8.12 (2026/08/12)
- Nueva función `contar_comunas()` para revisar rápidamente si faltan comunas en una tabla de datos o vector, o confirmar que estén todas.
- Menos mensajes irrelevantes en `validar_comunas()`.
- Se eliminan `poblacion_proyeccion` y `agregar_poblacion()` porque se traspasan al [nuevo paquete `{poblador}` especializado en datos de población de Chile.](https://bastianolea.github.io/poblador/)

# territorial 0.8.11 (2026/08/11)
- Nueva función `buscar_comuna()`, que facilita la búsqueda de comunas por texto parcial o inexacto en cualquier tabla de datos, o por defecto en `territorial::territorios`.
- Agregados ejemplos a `as_nombre_comuna()` y `as_nombre_region()`, gracias a `pkgcheck::pkgcheck()`

# territorial 0.8.9.2 (2026/08/06)
- Corrección de función `validar_comunas()` para arrojar error en caso de recibir listas
- Corrección de comuna mal escrita! Qué bochorno
- Nuevos tests para `comunas()`, para evitar nuevos bochornos
- Más tests para `agregar_macrozona()` y `acortar_regiones()`

# territorial 0.8.9 (2026/07/30)
- Las funciones `contextualizar()`, `limpiar_comunas()`, `validar_comunas()` y `validar_regiones()` ahora son más flexibles: se pueden usar sin especificar ningún argumento y asumirán que queremos validar las columnas `nombre_comuna` o `nombre_region` respectivamente, entregando mejores avisos y errores.
- Nuevos tests para confirmar que `limpiar_comunas()` funciona bien.
- Nuevo argumento para `ordenar_regiones()` en orden inverso, útil para algunas visualizaciones de datos.

# territorial 0.8.7 (2026/07/10)
- Tabla de datos con población comunal proyectada (2002-2035), base Censo 2017: `territorial::poblacion_proyeccion` (Nota: función removida y trasladada [al paquete `{poblador}`)](https://bastianolea.github.io/poblador/)
- Función para agregar población comunal a comunas: `territorial::agregar_poblacion()`

# territorial 0.8.6 (2026/07/08)
- Nueva función `as_nombre_region()` para convertir códigos de región (del 1 al 16) a nombres de región, y `as_codigo_region()` para convertir nombres de región a códigos de región.
- Mejora en `limpiar_comunas()` para casos de comunas con nombres que contienen sólo números

# territorial 0.8.5 (2026/07/06)
- Funciones `agregar_macrozona()` y `agregar_clasificacion()` ahora entregan sus resultados en factores ordenados (para poder ordenar de norte a sur, o para tener las clasificaciones en orden).

# territorial 0.8.4 (2026/07/03)
- Nueva función `agregar_macrozona()` para clasificar regiones de Chile, incluyendo 4 tipos de macrozonas
- Nueva función `acortar_regiones()` para acortar el nombre de las regiones de Chile

# territorial 0.8.3 (2026/07/02)
- Mejores avisos y errores en `territorial::is_nombre_comuna()`, `territorial::as_nombre_comuna()`, `territorial::is_codigo_comuna()` y  `territorial::as_codigo_comuna()`

# territorial 0.8.2 (2026/07/01)
- Se agregan pasos para limpiar casos especiales en `territorial::limpiar_comunas()`
- Nuevos artículos con casos de uso
- Viñetas con explicaciones de conceptos

# territorial 0.8.0
- Nueva función `territorial::ubicar_localidades()`
- Mejoras en funciones `territorial::validar_comunas()` y `territorial::validar_regiones()`

# territorial 0.7.7
- Mejoras en documentación de funciones
- Nuevas viñetas
- Corrección de lista de comunas
- Mejoras en pruebas unitarias
- Mejoras en documentación de funciones

# territorial 0.7.0
- Nueva función `territorial::limpiar_comunas()`
- Mejoras en pruebas unitarias

# territorial 0.4.0
- Nueva función `territorial::validar_comunas()`
- Nueva función `territorial::abreviar_comunas()`
- Nueva función `territorial::ubicar_comunas()`

# territorial 0.2.0
- Nuevas funciones `territorial::articulo_region()` y `territorial::redactar_region()` 
