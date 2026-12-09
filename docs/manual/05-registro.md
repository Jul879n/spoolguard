# 5. Registro

Video de este capítulo:

https://github.com/user-attachments/assets/897f4376-aebe-4b34-b784-9abea94f3267

## Qué ves

La vista **Registro** tiene dos pestañas: **Eventos** y **Quién imprimió qué**. Ambas comparten los filtros de la barra superior.

### Pestaña Eventos

![Pestaña Eventos](img/registro-eventos.png)

Cada fila es un trabajo o un aviso del sistema, del más reciente al más antiguo. La tabla se actualiza sola cada 2 segundos, salvo mientras escribes en la búsqueda o en las fechas.

| Columna | Contenido |
|---|---|
| Fecha | Fecha y hora del evento. |
| Estado | Ver la tabla de estados. |
| Documento | Nombre del trabajo tal como lo informa el sistema. En los avisos, el texto del aviso. |
| Impresora | Cola donde se envió («—» en los avisos). |
| Usuario | Usuario que imprimió. |
| Equipo | Solo en el panel del servidor: la etiqueta del token del PC que envió el evento, o el nombre del servidor si el trabajo llegó por su cola (capítulo [9](09-servidor.md)). |
| Origen | IP de origen del trabajo, o «local» si se imprimió en el mismo equipo. |
| Salida | Puerto o dirección de la impresora y tipo de conexión (por ejemplo «Red (IPP)», «USB», «Compartida (SMB)»). |
| Págs. | Páginas, si el sistema las informa; si no, «—». |
| Motivo | Por qué se permitió o se bloqueó (capítulo [4](04-reglas.md#motivos-en-el-registro)). |

| Estado | Significado |
|---|---|
| «✓ Permitido» | El trabajo salió hacia la impresora. |
| «✕ Bloqueado» | El trabajo se canceló antes de imprimir. |
| «✕ Bloqueado, pero salió impreso» | Se canceló cuando ya se estaba imprimiendo. Ver capítulo [11](11-problemas-frecuentes.md). |
| «ℹ Aviso» | Aviso del sistema (inicio de la app, búsqueda en la red, importación, etc.). |

### Filtros

![Registro filtrado](img/registro-filtros.png)

- **Todos** / **Permitidos** / **Bloqueados**. «Permitidos» incluye los avisos.
- Selector de impresora: «Todas las impresoras» o una en particular.
- Dos fechas: desde y hasta (incluidas).
- «Buscar…»: busca, sin distinguir mayúsculas, en documento, usuario, impresora, equipo, IP, sitio, aplicación y motivo.
- Chips «Usuario: X» y «Equipo: X»: aparecen al pulsar **Ver eventos** en la pestaña Quién imprimió qué. Se quitan con su ✕.

### Paginador

Al pie: «N registros», **Por página** (10, 25, 50 o 100), **‹ Anterior**, «Página N de M» y **Siguiente ›**.

### Pestaña Quién imprimió qué

![Pestaña Quién imprimió qué](img/registro-quien.png)

Totales agrupados por **Usuario**, **Equipo**, **Impresora** o **Decisión**, con los mismos filtros.

| Columna | Contenido |
|---|---|
| (grupo) | El usuario, equipo, impresora o decisión («Permitido» / «Bloqueado»). Sin dato: «(desconocido)». |
| Trabajos | Total de trabajos. |
| Permitidos / Bloqueados | Desglose. |
| Páginas | Suma de páginas informadas; «(parcial)» si algunos trabajos no las informaron; «—» si ninguno. |

La última fila, «Total», suma todo. Los avisos del sistema no cuentan como trabajos. Sin resultados, dice «Sin trabajos para estos filtros».

| Sistema | De dónde salen las páginas |
|---|---|
| Windows | Páginas que informa el spooler. |
| macOS / Linux / servidor | Atributo `job-impressions` de CUPS. |

## Cómo se hace

### Ver solo los bloqueos de una impresora en un rango de fechas

1. Pulsa **Bloqueados**.
2. Elige la impresora en el selector.
3. Escribe las fechas desde y hasta.
4. Escribe en «Buscar…», por ejemplo `factura`. La tabla se filtra mientras escribes.

### Ver los trabajos de un usuario

1. Pestaña **Quién imprimió qué**, agrupado por **Usuario**.
2. En la fila del usuario, pulsa **Ver eventos**.
3. Se abre la pestaña Eventos con el chip «Usuario: ana.rojas».
4. Para volver a ver todo, pulsa ✕ en el chip.

**Ver eventos** aparece al agrupar por Usuario o por Equipo.

### Exportar a CSV

- En Eventos, **Exportar CSV** guarda `registro-impresion.csv` con los filtros actuales. Columnas: `hora_unix`, `estado`, `documento`, `impresora`, `usuario`, `origen`, `motivo`, `equipo`, `puerto`, `tipo_conexion`, `sitio`, `aplicacion`, `paginas`, `bytes`, `decision`, `estado_final`, `origen_evento`, `id`.
- En Quién imprimió qué, **Exportar CSV** guarda `quien-imprimio-que.csv` con los totales.
- Se abre el diálogo de guardado del sistema. Al terminar aparece «Guardado: ruta».
- Las celdas que empiezan con `=`, `+`, `-` o `@` se guardan con un apóstrofo delante para que Excel no las tome como fórmulas.

### Borrar el registro

1. Pulsa **Borrar** (rojo).
2. Confirma en «¿Borrar todo el registro?» con **Borrar**, o pulsa **Cancelar**.

Se borra todo el registro, no solo lo filtrado. Si definiste contraseña, borrar exige haber entrado con ella.

### Cuánto tiempo se guarda

Por defecto 90 días. Se cambia en **Ajustes** → «Datos» → «Retención del registro (días)» (capítulo [7](07-ajustes-y-copias.md)).

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Sin registros» | No hay eventos con esos filtros. |
| «Guardado: …» | El CSV se guardó en esa ruta. |
| «Solo se pueden guardar archivos .json o .csv» | Cambiaste la extensión en el diálogo de guardado. |
