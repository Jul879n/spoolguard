# 10. Bandeja, menú y atajos

Video de este capítulo:

https://github.com/user-attachments/assets/c444706b-4cc2-45d1-a686-57a196757182

## Qué ves

### Ícono de la bandeja

SpoolGuard deja un ícono en la barra de menús (macOS) o en el área de notificación (Windows y Linux). Al pulsarlo se abre un menú:

| Entrada | Qué hace |
|---|---|
| Estado (no se puede pulsar) | «✓ Activo · N controladas · N bloqueos (24 h)» o «⏸ En pausa · …». Al arrancar dice «Iniciando…». |
| **Abrir SpoolGuard** | Muestra la ventana. |
| **Pausar control** / **Reanudar control** | Lo mismo que el botón de la barra lateral (capítulo [3](03-impresoras.md)). |
| **Salir** | Cierra la app y libera las colas. |

«N controladas» cuenta las impresoras con control propio activo; «bloqueos (24 h)», los trabajos bloqueados en las últimas 24 horas.

### Menú de la app (macOS)

| Menú | Entradas |
|---|---|
| SpoolGuard | Acerca de SpoolGuard, **Ajustes…** (⌘,), Ocultar, Ocultar otros, Mostrar todo, Salir (⌘Q) |
| Edición | Deshacer, Rehacer, Cortar, Copiar, Pegar, Seleccionar todo |
| Vista | **Impresoras** (⌘1), **Reglas** (⌘2), **Registro** (⌘3), **Ajustes** (⌘4), Pantalla completa |
| Ventana | Minimizar, Cerrar |

En Windows y Linux la barra de menú se oculta, pero los atajos siguen funcionando.

### Atajos de teclado

| Atajo (macOS) | Atajo (Windows / Linux) | Abre |
|---|---|---|
| ⌘1 | Ctrl+1 | Impresoras |
| ⌘2 | Ctrl+2 | Reglas |
| ⌘3 | Ctrl+3 | Registro |
| ⌘4 | Ctrl+4 | Ajustes |
| ⌘, | Ctrl+, | Ajustes |

Inventario y Asistente no tienen atajo: se abren desde la barra lateral.

### Notificaciones

Con «Notificar bloqueos» encendido (capítulo [7](07-ajustes-y-copias.md)), cada bloqueo muestra una notificación del sistema:

- Título «Impresión bloqueada», texto «documento → impresora».
- «Impresión bloqueada que ya había salido» si se canceló cuando ya se estaba imprimiendo (siempre se notifica).
- Con «Notificar impresiones permitidas», también «Impresión permitida».

El sistema tiene que permitir las notificaciones de SpoolGuard (asistente, paso 2).

## Cómo se hace

### Cerrar la ventana sin detener el control

Pulsa la X roja de la ventana (o ⌘W). La ventana se oculta y el control sigue activo en segundo plano. En macOS el ícono del Dock desaparece; la app queda en la barra de menús.

Para volver: ícono de la bandeja → **Abrir SpoolGuard**, o abre la app otra vez (solo hay una instancia: se muestra la ventana existente).

### Salir de verdad

Ícono de la bandeja → **Salir**, o ⌘Q (menú SpoolGuard → Salir). Al salir, SpoolGuard libera todas las colas que retenía: los trabajos vuelven a salir sin control hasta que la abras de nuevo.

### Qué pasa si la app se cierra de golpe

Al iniciar, la app lanza un proceso guardián. Si la app termina a la fuerza (por ejemplo, un fallo), el guardián libera las colas para que los trabajos no queden detenidos. Al abrir la app de nuevo, retoma el control: evalúa los trabajos retenidos y vuelve a retener las colas con reglas.

Con la protección previa en modo Estricto, los trabajos de esas colas no salen mientras la app esté cerrada (capítulo [7](07-ajustes-y-copias.md)).

### Arranque con el sistema

Con «Iniciar con el sistema» activo, la app arranca oculta en la bandeja (en macOS sin ícono en el Dock).

| Sistema | Cómo arranca |
|---|---|
| macOS | LaunchAgent del usuario con `--minimized`. Funciona con la sesión iniciada. |
| Windows | Valor `Run` del registro del usuario, con `--minimized`. |
| Linux | Lanzador de autoarranque del escritorio (`~/.config/autostart`), con `--minimized`. |

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Impresión bloqueada» | Un trabajo se canceló antes de imprimir. |
| «Impresión bloqueada que ya había salido» | Se canceló cuando ya se estaba imprimiendo; puede haber salido papel. Ver capítulo [11](11-problemas-frecuentes.md). |
| «Impresión permitida» | Solo con «Notificar impresiones permitidas». |
