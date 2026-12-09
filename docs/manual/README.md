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
| 1 | [Instalación y actualización](01-instalacion.md) | [PDF](pdf/01-instalacion.pdf) | [Video](../media/manual/01-instalacion.mp4) |
| 2 | [Configuración de inicio (asistente)](02-configuracion-de-inicio.md) | [PDF](pdf/02-configuracion-de-inicio.pdf) | [Video](../media/manual/02-configuracion-de-inicio.mp4) |
| 3 | [Impresoras](03-impresoras.md) | [PDF](pdf/03-impresoras.pdf) | [Video](../media/manual/03-impresoras.mp4) |
| 4 | [Reglas](04-reglas.md) | [PDF](pdf/04-reglas.pdf) | [Video](../media/manual/04-reglas.mp4) |
| 5 | [Registro](05-registro.md) | [PDF](pdf/05-registro.pdf) | [Video](../media/manual/05-registro.mp4) |
| 6 | [Inventario y red](06-inventario-y-red.md) | [PDF](pdf/06-inventario-y-red.pdf) | [Video](../media/manual/06-inventario-y-red.mp4) |
| 7 | [Ajustes y copias de seguridad](07-ajustes-y-copias.md) | [PDF](pdf/07-ajustes-y-copias.pdf) | [Video](../media/manual/07-ajustes-y-copias.mp4) |
| 8 | [Extensión de navegador](08-extension-navegador.md) | [PDF](pdf/08-extension-navegador.pdf) | [Video](../media/manual/08-extension-navegador.mp4) |
| 9 | [Servidor (panel web)](09-servidor.md) | [PDF](pdf/09-servidor.pdf) | [Video](../media/manual/09-servidor.mp4) |
| 10 | [Bandeja, menú y atajos](10-bandeja-menu-y-atajos.md) | [PDF](pdf/10-bandeja-menu-y-atajos.pdf) | [Video](../media/manual/10-bandeja-menu-y-atajos.mp4) |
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
