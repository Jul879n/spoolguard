# Videos del manual de SpoolGuard

Un video por tema, cada uno completo por sí solo: muestra y explica todo lo del tema, paso a paso, con voz y subtítulos en español. La voz es neuronal y local (Kokoro, voz «Dora»); los nombres en inglés (Chrome, Docker, Word…) se dicen como se pronuncian en Chile. Para consultar un dato puntual, cada video tiene su capítulo en el [manual](../../manual/README.md).

| Video | Tema | Duración | Capítulo |
|---|---|---|---|
| [![Instalación y actualización](01-instalacion.png)](01-instalacion.mp4) | **01 · Instalación y actualización** | 2:07 | [01-instalacion.md](../../manual/01-instalacion.md) |
| [![Configuración de inicio](02-configuracion-de-inicio.png)](02-configuracion-de-inicio.mp4) | **02 · Configuración de inicio** | 2:44 | [02-configuracion-de-inicio.md](../../manual/02-configuracion-de-inicio.md) |
| [![Impresoras](03-impresoras.png)](03-impresoras.mp4) | **03 · Impresoras** | 2:08 | [03-impresoras.md](../../manual/03-impresoras.md) |
| [![Reglas](04-reglas.png)](04-reglas.mp4) | **04 · Reglas** | 2:46 | [04-reglas.md](../../manual/04-reglas.md) |
| [![Registro](05-registro.png)](05-registro.mp4) | **05 · Registro** | 2:10 | [05-registro.md](../../manual/05-registro.md) |
| [![Inventario y red](06-inventario-y-red.png)](06-inventario-y-red.mp4) | **06 · Inventario y red** | 2:09 | [06-inventario-y-red.md](../../manual/06-inventario-y-red.md) |
| [![Ajustes y copias de seguridad](07-ajustes-y-copias.png)](07-ajustes-y-copias.mp4) | **07 · Ajustes y copias de seguridad** | 2:12 | [07-ajustes-y-copias.md](../../manual/07-ajustes-y-copias.md) |
| [![Extensión de navegador](08-extension-navegador.png)](08-extension-navegador.mp4) | **08 · Extensión de navegador** | 2:05 | [08-extension-navegador.md](../../manual/08-extension-navegador.md) |
| [![Servidor (panel web)](09-servidor.png)](09-servidor.mp4) | **09 · Servidor (panel web)** | 2:48 | [09-servidor.md](../../manual/09-servidor.md) |
| [![Bandeja, menú y atajos](10-bandeja-menu-y-atajos.png)](10-bandeja-menu-y-atajos.mp4) | **10 · Bandeja, menú y atajos** | 1:57 | [10-bandeja-menu-y-atajos.md](../../manual/10-bandeja-menu-y-atajos.md) |

## Cómo se hicieron

- **Interfaz de la app**: la interfaz real (`src/`, sin cambios) manejada en Chrome con un cursor visible, sobre un backend de demostración con datos ficticios («Comercial Andes»). Los textos, botones y mensajes son los de la app.
- **Panel del servidor y extensión**: el contenedor Docker real (`ghcr.io/jul879n/spoolguard:0.3.1`) y la extensión real, con trabajos enviados desde otros equipos de prueba. El equipo bloqueado no imprimió; el resto sí.
- **macOS** (instalar el `.dmg`, contraseña de administrador, imprimir desde TextEdit, barra de menús, menú y atajos, Terminal): escenas animadas que imitan el sistema. Los textos de SpoolGuard (menú de la barra, notificaciones, menús) son los del código; los diálogos de macOS son ilustrativos. La salida de Terminal es la real.
- Montaje con HyperFrames.
