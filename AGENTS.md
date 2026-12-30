# NA

- Priorizar código legible y mantenible antes que eficiencia o velocidad
- No crear funciones intermedias o *helpers* si no son solicitadas
- No crear archivos .Rd ni modificar Namespace ni Description

## Tests

- Al hacer tests, agregar
  [`suppressMessages()`](https://rdrr.io/r/base/message.html) o similar
  fuera del `expect_x()` para que al ejecutar los test no aparezcan
  mensajes.
