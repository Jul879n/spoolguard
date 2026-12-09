# Manual de uso de SpoolGuard

Versión 0.3.1. Manual pantalla por pantalla de la app de escritorio (macOS, Windows y Linux) y del panel web del servidor (Docker). Los capítulos 1 al 10 tienen su video.

También está en un solo archivo: [SpoolGuard-manual.pdf](SpoolGuard-manual.pdf). Índice de videos: [docs/media/manual](../media/manual/README.md).

## A quién va dirigido

- A quien administra la impresión de una oficina: instala la app, define las reglas y revisa el registro.
- A soporte técnico que monta el servidor en Docker y conecta los PC.

No hace falta saber programar. Cada capítulo trae todo lo necesario para su tema: no necesitas abrir otros documentos.

## Capítulos

| N.º | Capítulo | PDF | Video |
|---|---|---|---|
| 1 | [Instalación y actualización](01-instalacion.md) | [PDF](pdf/01-instalacion.pdf) | [Video](https://github.com/user-attachments/assets/08564e6e-3ac1-4326-990b-750d0ca62aa0) |
| 2 | [Configuración de inicio (asistente)](02-configuracion-de-inicio.md) | [PDF](pdf/02-configuracion-de-inicio.pdf) | [Video](https://github.com/user-attachments/assets/7aea1e99-d67d-4343-8bfc-a80a2f32fe02) |
| 3 | [Impresoras](03-impresoras.md) | [PDF](pdf/03-impresoras.pdf) | [Video](https://github.com/user-attachments/assets/77d8b6fd-305b-4123-9870-3a61c1133702) |
| 4 | [Reglas](04-reglas.md) | [PDF](pdf/04-reglas.pdf) | [Video](https://github.com/user-attachments/assets/22de48b6-540a-4f79-88bc-025f881a6ac4) |
| 5 | [Registro](05-registro.md) | [PDF](pdf/05-registro.pdf) | [Video](https://github.com/user-attachments/assets/897f4376-aebe-4b34-b784-9abea94f3267) |
| 6 | [Inventario y red](06-inventario-y-red.md) | [PDF](pdf/06-inventario-y-red.pdf) | [Video](https://github.com/user-attachments/assets/b652bc28-6e3d-412d-8cfd-685ffb81236d) |
| 7 | [Ajustes y copias de seguridad](07-ajustes-y-copias.md) | [PDF](pdf/07-ajustes-y-copias.pdf) | [Video](https://github.com/user-attachments/assets/b16a45da-8b30-4151-b42a-dfac65eaa893) |
| 8 | [Extensión de navegador](08-extension-navegador.md) | [PDF](pdf/08-extension-navegador.pdf) | [Video](https://github.com/user-attachments/assets/899fd1c0-b41a-4c04-adf2-25c49904ebb1) |
| 9 | [Servidor (panel web)](09-servidor.md) | [PDF](pdf/09-servidor.pdf) | [Video](https://github.com/user-attachments/assets/bde79f75-a47f-47d5-b929-ddbdefa377df) |
| 10 | [Bandeja, menú y atajos](10-bandeja-menu-y-atajos.md) | [PDF](pdf/10-bandeja-menu-y-atajos.pdf) | [Video](https://github.com/user-attachments/assets/c444706b-4cc2-45d1-a686-57a196757182) |
| 11 | [Problemas frecuentes](11-problemas-frecuentes.md) | [PDF](pdf/11-problemas-frecuentes.pdf) | — |

## Convenciones

- **Negrita**: texto exacto de un botón o de una opción de la interfaz (por ejemplo, **Pausar control**).
- «Comillas»: mensajes, títulos y estados tal como aparecen en pantalla (por ejemplo, «✓ Control activo»).
- `Código`: comandos, rutas de archivo y valores que se escriben tal cual.
- ⌘ es la tecla Comando de macOS; en Windows y Linux se usa Ctrl.
- Las capturas y los videos usan una organización ficticia, «Comercial Andes», con cuatro impresoras (Contabilidad, Bodega-Etiquetas, Recepcion y Gerencia), cuatro usuarios (ana.rojas, pedro.soto, carla.diaz y jorge.munoz) y tres equipos (PC-CAJA-01, PC-BODEGA y NB-GERENCIA).

## Cómo funciona, en una línea

SpoolGuard retiene cada trabajo en la cola de la impresora, lo compara con tus reglas (aplicación, sitio web o equipo de origen) y lo deja salir o lo cancela. Cada decisión queda en el Registro.

## Vistas de la app

| Vista | Para qué sirve | Capítulo |
|---|---|---|
| Impresoras | Activar el control por impresora y ver qué reglas le aplican | [3](03-impresoras.md) |
| Inventario | Ver todas las colas, sus puertos y buscar impresoras en la red | [6](06-inventario-y-red.md) |
| Reglas | Definir qué se bloquea o qué se permite | [4](04-reglas.md) |
| Registro | Ver qué se imprimió, qué se bloqueó y por qué | [5](05-registro.md) |
| Asistente | Volver a abrir la configuración de inicio | [2](02-configuracion-de-inicio.md) |
| Ajustes | Comportamiento, contraseña, versión, protección previa, extensión, copias y envío al servidor | [7](07-ajustes-y-copias.md) |
