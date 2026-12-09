# SpoolGuard

[English](README.en.md) · Español

SpoolGuard controla qué se imprime en una organización: retiene cada trabajo de la cola del sistema y lo libera o lo cancela según reglas por aplicación, sitio web y equipo de origen. Funciona como aplicación de escritorio (macOS, Windows, Linux) y como servidor en Docker para una cola de red compartida.

[![Licencia Apache-2.0](https://img.shields.io/badge/licencia-Apache--2.0-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/Jul879n/spoolguard)](https://github.com/Jul879n/spoolguard/releases/latest)

![Impresoras controladas](docs/img/impresoras.png)

## Qué hace

- **Reglas por aplicación, sitio web y equipo** (IP o nombre), en modo «bloquear coincidencias» o «permitir solo coincidencias».
- **Regla global y reglas por impresora**: la global se suma a la de cada impresora; si cualquiera bloquea, se bloquea.
- **Suspensión de reglas**: una regla se pausa por un rato o hasta reanudarla, sin borrarla.
- **Protección previa a la impresión**: apps como Word envían los trabajos sin retención; un filtro de CUPS (macOS/Linux) o un print processor del spooler (Windows) los hace esperar el veredicto antes de que salga papel ([guía](docs/proteccion-previa.md)).
- **Extensión de navegador** para reglas por sitio web ([guía](docs/instalar-extension.md)).
- **Modo servidor (Docker)**: cola IPP compartida y panel web para controlar varios PC ([guía](docs/docker.md)).
- **Registro e inventario**: quién imprimió qué, qué se bloqueó y por qué; inventario de impresoras y búsqueda en la red.

| Reglas | Registro |
|---|---|
| ![Reglas](docs/img/reglas.png) | ![Registro](docs/img/registro.png) |

| Inventario | Ajustes |
|---|---|
| ![Inventario](docs/img/inventario.png) | ![Ajustes](docs/img/ajustes.png) |

| Asistente de configuración | Panel del servidor |
|---|---|
| ![Asistente](docs/img/asistente.png) | ![Panel del servidor](docs/img/panel-servidor.png) |

Las capturas usan datos de ejemplo.

## Manual de uso

Manual completo en español, pantalla por pantalla, de la app de escritorio y del panel web del servidor. Cada capítulo se lee por sí solo y tiene su propio PDF.

- **Todo en un PDF:** [SpoolGuard-manual.pdf](docs/manual/SpoolGuard-manual.pdf)
- **Índice del manual:** [docs/manual](docs/manual/README.md)

| Capítulo | PDF |
|---|---|
| 1. [Instalación y actualización](docs/manual/01-instalacion.md) | [PDF](docs/manual/pdf/01-instalacion.pdf) |
| 2. [Configuración de inicio (asistente)](docs/manual/02-configuracion-de-inicio.md) | [PDF](docs/manual/pdf/02-configuracion-de-inicio.pdf) |
| 3. [Impresoras](docs/manual/03-impresoras.md) | [PDF](docs/manual/pdf/03-impresoras.pdf) |
| 4. [Reglas](docs/manual/04-reglas.md) | [PDF](docs/manual/pdf/04-reglas.pdf) |
| 5. [Registro](docs/manual/05-registro.md) | [PDF](docs/manual/pdf/05-registro.pdf) |
| 6. [Inventario y red](docs/manual/06-inventario-y-red.md) | [PDF](docs/manual/pdf/06-inventario-y-red.pdf) |
| 7. [Ajustes y copias de seguridad](docs/manual/07-ajustes-y-copias.md) | [PDF](docs/manual/pdf/07-ajustes-y-copias.pdf) |
| 8. [Extensión de navegador](docs/manual/08-extension-navegador.md) | [PDF](docs/manual/pdf/08-extension-navegador.pdf) |
| 9. [Servidor (panel web)](docs/manual/09-servidor.md) | [PDF](docs/manual/pdf/09-servidor.pdf) |
| 10. [Bandeja, menú y atajos](docs/manual/10-bandeja-menu-y-atajos.md) | [PDF](docs/manual/pdf/10-bandeja-menu-y-atajos.pdf) |
| 11. [Problemas frecuentes](docs/manual/11-problemas-frecuentes.md) | [PDF](docs/manual/pdf/11-problemas-frecuentes.pdf) |

## Videos

**Introducción (~45 s)**

https://github.com/user-attachments/assets/821313d9-f750-49e6-b1d5-b49086383b8d

**Tutorial (~3 min)**

https://github.com/user-attachments/assets/e7e5c7c8-608a-458e-8afa-51280af235d3

Con subtítulos y voz sintética en español (generada localmente); sin música de fondo. Hechos con HyperFrames.

### Tutoriales del manual

Un video por tema, cada uno completo por sí solo, con voz y subtítulos en español. Índice con miniaturas: [docs/media/manual](docs/media/manual/README.md).

**01 · Instalación y actualización** — [capítulo](docs/manual/01-instalacion.md) · [PDF](docs/manual/pdf/01-instalacion.pdf)

https://github.com/user-attachments/assets/08564e6e-3ac1-4326-990b-750d0ca62aa0

**02 · Configuración de inicio** — [capítulo](docs/manual/02-configuracion-de-inicio.md) · [PDF](docs/manual/pdf/02-configuracion-de-inicio.pdf)

https://github.com/user-attachments/assets/7aea1e99-d67d-4343-8bfc-a80a2f32fe02

**03 · Impresoras** — [capítulo](docs/manual/03-impresoras.md) · [PDF](docs/manual/pdf/03-impresoras.pdf)

https://github.com/user-attachments/assets/77d8b6fd-305b-4123-9870-3a61c1133702

**04 · Reglas** — [capítulo](docs/manual/04-reglas.md) · [PDF](docs/manual/pdf/04-reglas.pdf)

https://github.com/user-attachments/assets/22de48b6-540a-4f79-88bc-025f881a6ac4

**05 · Registro** — [capítulo](docs/manual/05-registro.md) · [PDF](docs/manual/pdf/05-registro.pdf)

https://github.com/user-attachments/assets/897f4376-aebe-4b34-b784-9abea94f3267

**06 · Inventario y red** — [capítulo](docs/manual/06-inventario-y-red.md) · [PDF](docs/manual/pdf/06-inventario-y-red.pdf)

https://github.com/user-attachments/assets/b652bc28-6e3d-412d-8cfd-685ffb81236d

**07 · Ajustes y copias de seguridad** — [capítulo](docs/manual/07-ajustes-y-copias.md) · [PDF](docs/manual/pdf/07-ajustes-y-copias.pdf)

https://github.com/user-attachments/assets/b16a45da-8b30-4151-b42a-dfac65eaa893

**08 · Extensión de navegador** — [capítulo](docs/manual/08-extension-navegador.md) · [PDF](docs/manual/pdf/08-extension-navegador.pdf)

https://github.com/user-attachments/assets/899fd1c0-b41a-4c04-adf2-25c49904ebb1

**09 · Servidor (panel web)** — [capítulo](docs/manual/09-servidor.md) · [PDF](docs/manual/pdf/09-servidor.pdf)

https://github.com/user-attachments/assets/bde79f75-a47f-47d5-b929-ddbdefa377df

**10 · Bandeja, menú y atajos** — [capítulo](docs/manual/10-bandeja-menu-y-atajos.md) · [PDF](docs/manual/pdf/10-bandeja-menu-y-atajos.pdf)

https://github.com/user-attachments/assets/c444706b-4cc2-45d1-a686-57a196757182

## Instalación rápida

Descarga el archivo de tu sistema desde la [última release](https://github.com/Jul879n/spoolguard/releases/latest):

| Sistema | Archivo |
|---|---|
| macOS Apple Silicon | `SpoolGuard-<versión>-macos-arm64.dmg` |
| macOS Intel | `SpoolGuard-<versión>-macos-x86_64.dmg` |
| Windows | `SpoolGuard-<versión>-windows-x64.msi` |
| Debian / Ubuntu | `SpoolGuard-<versión>-linux-amd64.deb` |
| Fedora / RHEL / openSUSE | `SpoolGuard-<versión>-linux-x86_64.rpm` |
| Extensión de navegador | `SpoolGuard-extension-<versión>.zip` |
| Servidor (Docker) | `ghcr.io/jul879n/spoolguard` |

Los instaladores **no están firmados ni notarizados**: macOS (Gatekeeper) y Windows (SmartScreen) mostrarán un aviso la primera vez. Pasos exactos en [docs/instalacion.md](docs/instalacion.md). La app muestra su versión y busca actualizaciones desde Ajustes; los releases nuevos llevan firma minisign y atestación de procedencia ([cómo verificarlos](docs/firma-releases.md)).

Servidor en Docker:

```
curl -O https://raw.githubusercontent.com/Jul879n/spoolguard/main/deploy/compose.ghcr.yml
CONTROL_ADMIN_PASSWORD='una-clave-larga' PRINTERS='Oficina=socket://192.168.1.50:9100' \
  docker compose -f compose.ghcr.yml up -d
```

## Primeros pasos

La app abre sola el asistente **Configuración de inicio** la primera vez. Guía con capturas: [docs/primeros-pasos.md](docs/primeros-pasos.md).

## Documentación

| Tema | Archivo |
|---|---|
| Manual de uso (capítulos, PDF y videos) | [docs/manual/](docs/manual/README.md) · [PDF](docs/manual/SpoolGuard-manual.pdf) · [videos](docs/media/manual/README.md) |
| Instalación por sistema y desinstalación | [docs/instalacion.md](docs/instalacion.md) |
| Firma y verificación de releases | [docs/firma-releases.md](docs/firma-releases.md) |
| Primeros pasos | [docs/primeros-pasos.md](docs/primeros-pasos.md) |
| Protección previa a la impresión | [docs/proteccion-previa.md](docs/proteccion-previa.md) |
| Servidor con Docker | [docs/docker.md](docs/docker.md) · referencia completa: [docs/modo-servidor.md](docs/modo-servidor.md) |
| Extensión de navegador | [docs/instalar-extension.md](docs/instalar-extension.md) |
| Red y cortafuegos (impresión directa) | [docs/guia-red.md](docs/guia-red.md) |
| Funcionamiento, persistencia y cierre | [docs/funcionamiento.md](docs/funcionamiento.md) |
| Plan y estado del proyecto | [docs/PLAN.md](docs/PLAN.md) |

Archivos compose listos para usar: carpeta [`deploy/`](deploy/).

## Estado de verificación

Verificado:

- macOS: control de cola con CUPS real; extensión probada en Chrome 157. Pruebas con hardware real hechas por el usuario (2026-11-25): bloqueo y liberación en una impresora USB (Printronix) con Word.
- Linux: CUPS real en CI (`.github/workflows/test.yml`, prueba `core/tests/cups_linux.rs`).
- Windows: spooler probado en un runner real de CI con una impresora virtual (Microsoft Print to PDF) (`core/tests/spooler_windows.rs`).
- Reglas y host de Native Messaging: pruebas unitarias del núcleo, en CI en los tres sistemas.

No verificado:

- Impresora de red con IPP y TSC TH240 en hardware real: sin confirmar.
- La interfaz en un Windows real ni en un Linux de escritorio; los instaladores `.msi`, `.deb` y `.rpm` salen de CI y no se han probado instalados en equipos reales.
- Edge y Firefox con la extensión.
- Impresión directa a la IP de la impresora (puerto 9100): la app no puede controlarla; solo se evita con firewall o VLAN ([docs/guia-red.md](docs/guia-red.md)).
- CUPS no entrega la aplicación de origen del trabajo: solo nombre del documento, usuario y host de origen. Las reglas por aplicación pueden caer en «Trabajos sin datos suficientes».

## Desarrollo

```
npm ci
npx tauri dev
npx tauri build --bundles dmg         # macOS; deb,rpm en Linux; msi en Windows
cargo test -p control-core            # reglas, host nativo, spooler (Windows)
```

Código: `src/` (interfaz), `src-tauri/` (app), `core/` (reglas, CUPS, spooler, host nativo), `extension/` (navegador), `docker/` y `server/` (modo servidor). CI: `test.yml` (pruebas en Ubuntu, Windows y macOS, con CUPS real en Linux) y `release.yml` (instaladores, release e imagen Docker al subir una etiqueta `v*`).

## Contribuir

Solo se aceptan pull requests; ver [CONTRIBUTING.md](CONTRIBUTING.md).

## Licencia

SpoolGuard es software libre bajo la licencia [Apache-2.0](LICENSE). Puedes usarlo, modificarlo y redistribuirlo, también con fines comerciales, conservando el aviso de copyright y la licencia. Ver [NOTICE](NOTICE).
