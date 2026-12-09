# Videos del manual de SpoolGuard

Un video por tema, cada uno completo por sí solo: muestra y explica todo lo del tema, paso a paso, con voz y subtítulos en español. La voz es neuronal y local (Kokoro, voz «Dora»); los nombres en inglés (Chrome, Docker, Word…) se dicen como se pronuncian en Chile. Para consultar un dato puntual, cada video tiene su capítulo en el [manual](../../manual/README.md).

| Video | Tema | Duración | Capítulo |
|---|---|---|---|
| [![Instalación y actualización](01-instalacion.png)](https://github.com/user-attachments/assets/08564e6e-3ac1-4326-990b-750d0ca62aa0) | **01 · Instalación y actualización** | 2:07 | [01-instalacion.md](../../manual/01-instalacion.md) |
| [![Configuración de inicio](02-configuracion-de-inicio.png)](https://github.com/user-attachments/assets/7aea1e99-d67d-4343-8bfc-a80a2f32fe02) | **02 · Configuración de inicio** | 2:44 | [02-configuracion-de-inicio.md](../../manual/02-configuracion-de-inicio.md) |
| [![Impresoras](03-impresoras.png)](https://github.com/user-attachments/assets/77d8b6fd-305b-4123-9870-3a61c1133702) | **03 · Impresoras** | 2:08 | [03-impresoras.md](../../manual/03-impresoras.md) |
| [![Reglas](04-reglas.png)](https://github.com/user-attachments/assets/22de48b6-540a-4f79-88bc-025f881a6ac4) | **04 · Reglas** | 2:46 | [04-reglas.md](../../manual/04-reglas.md) |
| [![Registro](05-registro.png)](https://github.com/user-attachments/assets/897f4376-aebe-4b34-b784-9abea94f3267) | **05 · Registro** | 2:10 | [05-registro.md](../../manual/05-registro.md) |
| [![Inventario y red](06-inventario-y-red.png)](https://github.com/user-attachments/assets/b652bc28-6e3d-412d-8cfd-685ffb81236d) | **06 · Inventario y red** | 2:09 | [06-inventario-y-red.md](../../manual/06-inventario-y-red.md) |
| [![Ajustes y copias de seguridad](07-ajustes-y-copias.png)](https://github.com/user-attachments/assets/b16a45da-8b30-4151-b42a-dfac65eaa893) | **07 · Ajustes y copias de seguridad** | 2:12 | [07-ajustes-y-copias.md](../../manual/07-ajustes-y-copias.md) |
| [![Extensión de navegador](08-extension-navegador.png)](https://github.com/user-attachments/assets/899fd1c0-b41a-4c04-adf2-25c49904ebb1) | **08 · Extensión de navegador** | 2:05 | [08-extension-navegador.md](../../manual/08-extension-navegador.md) |
| [![Servidor (panel web)](09-servidor.png)](https://github.com/user-attachments/assets/bde79f75-a47f-47d5-b929-ddbdefa377df) | **09 · Servidor (panel web)** | 2:48 | [09-servidor.md](../../manual/09-servidor.md) |
| [![Bandeja, menú y atajos](10-bandeja-menu-y-atajos.png)](https://github.com/user-attachments/assets/c444706b-4cc2-45d1-a686-57a196757182) | **10 · Bandeja, menú y atajos** | 1:57 | [10-bandeja-menu-y-atajos.md](../../manual/10-bandeja-menu-y-atajos.md) |

## Cómo se hicieron

- **Interfaz de la app**: la interfaz real (`src/`, sin cambios) manejada en Chrome con un cursor visible, sobre un backend de demostración con datos ficticios («Comercial Andes»). Los textos, botones y mensajes son los de la app.
- **Panel del servidor y extensión**: el contenedor Docker real (`ghcr.io/jul879n/spoolguard:0.3.1`) y la extensión real, con trabajos enviados desde otros equipos de prueba. El equipo bloqueado no imprimió; el resto sí.
- **macOS** (instalar el `.dmg`, contraseña de administrador, imprimir desde TextEdit, barra de menús, menú y atajos, Terminal): escenas animadas que imitan el sistema. Los textos de SpoolGuard (menú de la barra, notificaciones, menús) son los del código; los diálogos de macOS son ilustrativos. La salida de Terminal es la real.
- Montaje con HyperFrames.
