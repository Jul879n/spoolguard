# 1. Instalación y actualización

Video de este capítulo:

https://github.com/user-attachments/assets/08564e6e-3ac1-4326-990b-750d0ca62aa0

## Qué ves

SpoolGuard se descarga desde la [página de releases](https://github.com/Jul879n/spoolguard/releases/latest). Hay un archivo por sistema:

| Sistema | Archivo |
|---|---|
| macOS Apple Silicon (M1 o posterior) | `SpoolGuard-0.3.1-macos-arm64.dmg` |
| macOS Intel | `SpoolGuard-0.3.1-macos-x86_64.dmg` |
| Windows (x64) | `SpoolGuard-0.3.1-windows-x64.msi` |
| Debian / Ubuntu | `SpoolGuard-0.3.1-linux-amd64.deb` |
| Fedora / RHEL / openSUSE | `SpoolGuard-0.3.1-linux-x86_64.rpm` |
| Extensión de navegador | `SpoolGuard-extension-0.3.1.zip` |
| Servidor | imagen `ghcr.io/jul879n/spoolguard` (capítulo [9](09-servidor.md)) |

Para saber qué procesador tiene un Mac: menú Apple → «Acerca de este Mac». Si dice «Apple M…», usa `arm64`; si dice «Intel», usa `x86_64`.

Los instaladores no están firmados con certificado de Windows ni notarizados por Apple. Por eso el sistema muestra un aviso la primera vez que se abren. Junto a los instaladores, cada release publica archivos para comprobar que no fueron alterados ni reemplazados:

| Archivo | Para qué sirve |
|---|---|
| `<instalador>.minisig` | Firma minisign de ese instalador. |
| `SHA256SUMS` | SHA-256 de todos los instaladores y de la extensión. |
| `SHA256SUMS.minisig` | Firma minisign de `SHA256SUMS`. |
| Atestación de procedencia | Registro firmado por GitHub de que el archivo salió del proceso de publicación del repositorio. |

La app comprueba estas firmas al actualizarse; también puedes comprobarlas a mano (más abajo). La firma la verifica SpoolGuard, no el sistema operativo: **no elimina** el aviso de SmartScreen en Windows ni el bloqueo de Gatekeeper en macOS.

## Cómo se hace

### Instalar en macOS

1. Descarga el `.dmg` de tu procesador y ábrelo con doble clic.
2. En la ventana que aparece, arrastra **SpoolGuard** a la carpeta **Aplicaciones**. Si ya tenías una versión anterior, macOS pregunta si quieres reemplazarla: elige **Reemplazar**.
3. Abre SpoolGuard desde Aplicaciones.
4. Si macOS dice que no puede comprobar el desarrollador, haz clic derecho sobre la app → **Abrir** → **Abrir**. También sirve intentar abrirla una vez y luego ir a Ajustes del Sistema → Privacidad y seguridad → **Abrir de todos modos**.
5. Acepta las notificaciones cuando macOS las pida.
6. Se abre el asistente «Configuración de inicio» (capítulo [2](02-configuracion-de-inicio.md)). En su primer paso se activa la protección previa a la impresión, que pide la contraseña de administrador en un diálogo del sistema.

### Instalar en Windows

1. Descarga el `.msi` y ábrelo con doble clic.
2. SmartScreen muestra «Windows protegió su PC»: pulsa **Más información** → **Ejecutar de todas formas**.
3. Sigue el instalador. Para una instalación silenciosa, como administrador:

   ```
   msiexec /i "SpoolGuard-0.3.1-windows-x64.msi" /qn
   ```

4. Abre SpoolGuard desde el menú Inicio.
5. En el primer paso del asistente se activa la protección previa a la impresión; Windows pide confirmar el permiso de administrador (UAC) una vez.

### Instalar en Linux

```
sudo apt install ./SpoolGuard-0.3.1-linux-amd64.deb
# o en Fedora / RHEL / openSUSE
sudo dnf install ./SpoolGuard-0.3.1-linux-x86_64.rpm
```

Requiere CUPS con sus comandos `lpstat`, `lpadmin`, `lp`, `cancel` e `ipptool`. La bandeja usa `libayatana-appindicator3`. Los paquetes no están firmados. La protección previa se activa desde el asistente y pide la contraseña de administrador con `pkexec`.

### Permisos que necesita

| Permiso | Para qué |
|---|---|
| Administrador del equipo | Activar o quitar la retención de una cola. En macOS y Linux la app usa `lpadmin`, que normalmente exige ser administrador (grupo `admin` o `lpadmin`, o root). Con un usuario estándar puede fallar: en Linux, agrega al usuario al grupo `lpadmin`, o haz la configuración inicial con un administrador y comprueba después que los usuarios estándar pueden operar. En Windows la retención pausa la cola y requiere permisos sobre la impresora (capítulo [3](03-impresoras.md)). |
| Cancelar trabajos de otros usuarios | En CUPS puede requerir permisos adicionales; existe la opción `cupsctl --user-cancel-any` (evalúa el riesgo antes de usarla). |
| Notificaciones | Ver los avisos de bloqueo. |
| Iniciar con el sistema | En **Ajustes**. Tras reiniciar, comprueba que aparece el ícono en la bandeja. Si el equipo hace de servidor de impresión compartido, deja el inicio de sesión automático: en macOS el inicio automático solo funciona con la sesión iniciada. |

Los usuarios que imprimen deben usar cuentas estándar, no de administrador.

### Primer arranque

- La app abre el asistente «Configuración de inicio» una sola vez. Después se vuelve a abrir desde **Asistente** en la barra lateral.
- En la barra lateral, abajo, ves el estado del control («✓ Control activo»), el botón **Pausar control**, el resumen «N impresoras · N controladas» y la versión instalada (por ejemplo «v0.3.1»).
- Con «Iniciar con el sistema» activado, la app arranca oculta en la bandeja (en macOS, en la barra de menús).
- La X de la ventana solo la oculta en la bandeja: el control sigue activo. Para cerrar la app de verdad usa **Salir** en la bandeja o ⌘Q; al salir se liberan las colas.
- Si la app se cierra a la fuerza (por un fallo o porque se mató el proceso), un proceso guardián que se lanza con ella libera las colas. Al volver a abrirla retoma el control: evalúa los trabajos retenidos y libera las colas que ya no tienen una regla activa.
- Abrir la app dos veces solo muestra la ventana que ya está abierta.
- Si la configuración guardada está dañada, la app la renombra a `config.json.corrupto-<marca de tiempo>`, restaura el último respaldo válido (`config.json.bak`) y lo anota en el Registro. Sin respaldo, parte con los valores por defecto.

### Actualizar desde la app

![Tarjeta Versión en Ajustes](img/ajustes-version.png)

1. Ve a **Ajustes** → tarjeta «Versión». Muestra «SpoolGuard v0.3.1».
2. Pulsa **Buscar actualización**. Mientras consulta, el botón dice «Buscando…». La app solo consulta GitHub cuando pulsas este botón.
3. Si hay una versión nueva, aparece «Hay una versión nueva: vX.Y.Z», con sus notas y el botón **Descargar e instalar** (con el tamaño y el aviso «se verifica la firma antes de abrir el instalador»).
4. Pulsa **Descargar e instalar**. Verás una barra con «Descargando… N%».
5. Al terminar aparece «✓ Firma verificada» y «Se abrió el instalador (nombre del archivo). Sigue sus pasos para terminar.».
   - macOS: se abre el `.dmg`; arrastra la app a Aplicaciones.
   - Windows: se inicia `msiexec`.
   - Linux: se abre el `.deb` o `.rpm` con el gestor de paquetes. Si no se abre, el archivo queda en la subcarpeta `updates/` de la carpeta de datos (ver «Desinstalar»); instálalo con `sudo apt install ./archivo.deb` o `sudo dnf install ./archivo.rpm`.

Nada se instala sin que completes el instalador. Antes de abrirlo, la app:

1. Descarga solo desde las releases de SpoolGuard en GitHub, con un tope de 200 MiB.
2. Verifica la firma de `SHA256SUMS`, que el SHA-256 del archivo coincida con su línea y la firma `.minisig` del instalador.
3. Si falla cualquier comprobación, borra el archivo y muestra el motivo. Un release que no trae firmas no se descarga desde la app: descárgalo desde la página del release.

Los archivos descargados quedan en la subcarpeta `updates/` de la carpeta de datos.

El panel web del servidor no tiene esta tarjeta: el servidor se actualiza bajando la imagen Docker nueva (capítulo [9](09-servidor.md)).

### Verificar a mano una descarga (opcional)

Sirve para comprobar un instalador antes de abrirlo por primera vez. Descarga en la misma carpeta el instalador, `SHA256SUMS`, `SHA256SUMS.minisig` y el `.minisig` del instalador. Necesitas [minisign](https://jedisct1.github.io/minisign/) y, para la procedencia, GitHub CLI (`gh`).

Clave pública de SpoolGuard (ID `D32219095D4FB0F6`):

```
untrusted comment: minisign public key: D32219095D4FB0F6
RWT2sE9dCRki0zPwG/uvsyUeU11Ckbk+/Y5E1NimghhGqIBAep88Sl+K
```

```bash
# 1) Firma de un instalador
minisign -V -P RWT2sE9dCRki0zPwG/uvsyUeU11Ckbk+/Y5E1NimghhGqIBAep88Sl+K -m SpoolGuard-X.Y.Z-macos-arm64.dmg

# 2) Firma de SHA256SUMS y suma del archivo
minisign -V -P RWT2sE9dCRki0zPwG/uvsyUeU11Ckbk+/Y5E1NimghhGqIBAep88Sl+K -m SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS          # macOS: shasum -a 256 -c --ignore-missing SHA256SUMS

# 3) Procedencia
gh attestation verify SpoolGuard-X.Y.Z-macos-arm64.dmg --repo Jul879n/spoolguard
```

`minisign -V` debe terminar con `Signature and comment signature verified` y un comentario `file:<nombre del archivo>`.

| Sistema | Cómo |
|---|---|
| macOS | Los comandos de arriba, con `shasum -a 256 -c --ignore-missing SHA256SUMS` en el paso 2. |
| Windows | `minisign` y `gh` se descargan como ejecutables. Para el SHA-256, en PowerShell: `(Get-FileHash archivo.msi -Algorithm SHA256).Hash`, y compáralo con la línea del archivo en `SHA256SUMS`. |
| Linux | Los comandos de arriba tal cual. |

### Desinstalar

1. Si activaste la protección previa, desactívala antes, con la app aún instalada: **Ajustes** → «Protección previa a la impresión» → **Desactivar**.
   - Si en Windows desinstalas sin desactivarla, las colas siguen apuntando al procesador `spoolguardpp`: la impresión no se rompe, pero el primer trabajo de cada minuto espera 10 s. Para corregirlo, reinstala SpoolGuard, pulsa **Desactivar** y vuelve a desinstalar.
   - En macOS y Linux, si la app ya no abre, quítala a mano con el script que la app dejó en su carpeta de datos al activarla: `sudo sh "<carpeta de datos>/guard-cups.sh" uninstall`. Restaura las colas a su configuración original.
2. En **Ajustes**, apaga «Iniciar con el sistema».
3. Sal de la app desde la bandeja (**Salir**) o con ⌘Q. Al salir se liberan las colas.
4. Borra la app:
   - macOS: mueve SpoolGuard de Aplicaciones a la Papelera.
   - Windows: Configuración → Aplicaciones → SpoolGuard → Desinstalar (o `msiexec /x` con el `.msi`).
   - Linux: `sudo apt remove spoolguard` o `sudo dnf remove spoolguard` (confirma el nombre con `dpkg -l | grep -i spoolguard` o `rpm -qa | grep -i spoolguard`).
5. Opcional: borra la carpeta de datos (contiene reglas y registro).

| Sistema | Carpeta de datos |
|---|---|
| macOS | `~/Library/Application Support/cl.cohasa.controlimpresion/` |
| Windows | `%APPDATA%\cl.cohasa.controlimpresion\` |
| Linux | `~/.local/share/cl.cohasa.controlimpresion/` |

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «✓ Al día · v0.3.1» | Tienes la última versión. |
| «Sin conexión» | No se pudo consultar GitHub. Revisa la red y vuelve a intentar. |
| «Hay una versión nueva: vX.Y.Z» | Hay una versión más reciente publicada. |
| «No hay instalador para este sistema; descárgalo desde la página.» | El release no trae instalador para tu sistema. El botón **Ver la versión en GitHub** abre la página. |
| «✓ Firma verificada» | El instalador descargado coincide con su firma y su SHA-256, y se abrió. |
| «✕ Verificación fallida» | La firma o el SHA-256 no coinciden. El archivo se borra y «No se abrió el instalador.». |
| «Descarga interrumpida: …» | Se cortó la descarga. Vuelve a pulsar **Buscar actualización**. |
| «El release no incluye firma ni SHA256SUMS: no se descarga» | Ese release no trae firmas. Descarga el instalador desde la página del release. |
| «El SHA-256 no coincide con SHA256SUMS» | El archivo descargado no es el publicado. La app lo borra. |
| «El instalador supera el tamaño máximo permitido» | La descarga pasó el tope de 200 MiB y se detuvo. |
| «GitHub limitó las solicitudes; inténtalo más tarde» | GitHub rechazó la consulta por exceso de solicitudes. Espera y vuelve a intentar. |
| «No se pudo abrir el instalador (ruta): …» | El archivo se verificó pero el sistema no lo abrió. Ábrelo a mano desde esa ruta. |
| «Configuración dañada: se restauró el último respaldo válido» | En el Registro, al iniciar: `config.json` no se podía leer y se usó `config.json.bak`. |
| «Configuración dañada sin respaldo: se inició con valores por defecto» | En el Registro, al iniciar: no había respaldo válido. Revisa reglas y ajustes, o importa una copia de seguridad (capítulo [7](07-ajustes-y-copias.md)). |
