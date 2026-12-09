# 8. Extensión de navegador

Video de este capítulo:

https://github.com/user-attachments/assets/899fd1c0-b41a-4c04-adf2-25c49904ebb1

## Qué ves

La extensión «SpoolGuard Web» es opcional. Hace falta para que las reglas por sitio web funcionen bien:

- **Con la extensión**: al imprimir desde un sitio bloqueado (botón de la página o ⌘P / Ctrl+P), el navegador muestra «Impresión bloqueada por política» y no se envía nada a la impresora. Al imprimir desde un sitio permitido, la extensión le dice a la app qué sitio era, y queda en el Registro.
- **Sin la extensión**: la app solo reconoce el sitio si el título de la página incluye el dominio.

Las reglas por aplicación o por equipo no necesitan la extensión. Muchas páginas no incluyen el dominio en su título, así que sin la extensión las reglas por sitio fallan con frecuencia.

### Tarjeta «Extensión de navegador» en Ajustes

En **Ajustes**, la tarjeta «Extensión de navegador (opcional, para sitios web)» muestra:

- **Estado**:
  - «✓ Extensión conectada (hace N s)»: la extensión habló con la app hace menos de 3 minutos.
  - «⏳ Host registrado; falta cargar la extensión»: la app quedó lista, pero falta cargar la extensión en el navegador.
  - «— Sin navegador compatible»: no se encontró ningún navegador donde registrar la conexión.
- Entre paréntesis, los navegadores donde quedó registrada la conexión con la app. La conexión se registra sola cada vez que abres SpoolGuard.
- La carpeta de la extensión en este equipo.
- Los botones **Abrir carpeta de la extensión**, **Abrir chrome://extensions**, **Descargar extensión (.zip)** e **Instalar en navegador…**.

Al abrirse, la app copia la extensión a su carpeta de datos:

| Sistema | Carpeta de la extensión |
|---|---|
| macOS | `~/Library/Application Support/cl.cohasa.controlimpresion/extension` |
| Windows | `%APPDATA%\cl.cohasa.controlimpresion\extension` |
| Linux | `~/.local/share/cl.cohasa.controlimpresion/extension` |

La ruta exacta de tu equipo siempre aparece en la tarjeta; úsala si no coincide con la tabla.

### Diálogo «Instalar en navegador»

![Diálogo Instalar en navegador](img/instalar-extension.png)

Se abre desde **Ajustes** → **Instalar en navegador…** o desde el paso 5 del asistente. Tiene:

- **Navegador**: los detectados en el equipo (Chrome, Edge, Chromium, Brave o Firefox).
- **Perfil**: solo si el navegador tiene más de uno. Muestra el nombre y el correo del perfil.
- Los pasos para ese navegador.
- **Abrir y copiar ruta**: actualiza la carpeta de la extensión, abre la página de extensiones en ese perfil y copia la ruta de la carpeta al portapapeles («Ruta copiada»). Si no puede copiarla, aparece el cuadro «Ruta (no se pudo copiar; cópiala manualmente)» con la ruta seleccionada.

Si no hay navegadores compatibles, el diálogo dice «No se detectó ningún navegador compatible».

La app no puede terminar la instalación sola: el último paso («Cargar descomprimida» o «Cargar complemento temporal…») lo haces tú en el navegador.

### El popup de la extensión

Al pulsar el ícono de SpoolGuard Web en la barra del navegador se abre un panel con tres tarjetas:

- **Conexión**: modo **Escritorio** o **Servidor**, estado de la conexión y «Última sincronización: …». Botón **Buscar actualización**.
- **Este sitio**: el dominio de la pestaña y si se puede imprimir.
- **Reglas activas**: «Bloqueados N» y, si hay lista de solo permitir, «Solo permitir N», con los dominios.

Abajo, **Actualizar reglas** pide las reglas otra vez.

## Cómo se hace

### Antes de empezar

1. SpoolGuard debe estar instalado y abierto en el equipo (capítulo [1](01-instalacion.md)). Al abrirse registra la conexión con los navegadores instalados.
2. Cierra las ventanas del navegador que no necesites.
3. Si usas varios perfiles del navegador, ten claro en cuál se imprime.

### Instalar en Chrome, Edge, Chromium o Brave

1. Abre SpoolGuard → **Ajustes** → **Instalar en navegador…**.
2. Elige el navegador y el perfil donde se imprime.
3. Pulsa **Abrir y copiar ruta**. Se abre la página de extensiones en ese perfil:

   | Navegador | Página de extensiones |
   |---|---|
   | Chrome | `chrome://extensions` |
   | Chromium | `chrome://extensions` |
   | Edge | `edge://extensions` |
   | Brave | `brave://extensions` |

   Si el navegador ya estaba abierto, aparece «El navegador ya estaba abierto: se usó su último perfil activo.»: revisa que la página quedó en el perfil correcto.
4. Activa «Modo de desarrollador» (en Chrome, arriba a la derecha).
5. Pulsa «Cargar descomprimida» (aparece al activar el modo). Se abre un selector de carpetas; pega la ruta copiada:
   - **macOS**: pulsa ⌘⇧G, pega la ruta con ⌘V, pulsa Enter y luego **Abrir** o **Seleccionar**.
   - **Windows**: haz clic en la barra de direcciones del selector (arriba), pega la ruta con Ctrl+V, pulsa Enter y luego **Seleccionar carpeta**.
   - **Linux**: pulsa Ctrl+L en el selector, pega la ruta con Ctrl+V, pulsa Enter y confirma. La carpeta `.local` está oculta; pegar la ruta evita buscarla.
6. Aparece la tarjeta «SpoolGuard Web», activada, con el ID `afjahbecgkkpbenpmgelpiceakiolikp`.
7. Fija el ícono: pulsa el ícono de puzzle (Extensiones) de la barra de herramientas y luego el alfiler junto a «SpoolGuard Web».
8. Comprueba: el ícono muestra una insignia verde «✓» y el popup dice «Conectada con la app». En Ajustes de SpoolGuard el estado pasa a «✓ Extensión conectada (hace N s)». Una insignia roja «!» indica que no hay conexión (ver «Mensajes que puedes ver»).

La insignia puede tardar unos segundos. Chrome no permite que la app instale la extensión sola: el paso manual es obligatorio.

También puedes hacerlo sin el diálogo: abre la página de extensiones a mano (o pulsa **Abrir chrome://extensions** en Ajustes), sigue desde el paso 4 y elige la carpeta de la tabla de la tarjeta «Extensión de navegador». **Abrir carpeta de la extensión** la abre en el explorador de archivos.

### Varios perfiles del navegador

La extensión se instala por perfil. Si en el equipo se imprime desde varios perfiles, repite la instalación en cada uno; en el diálogo elige cada vez el perfil correspondiente. Un perfil sin la extensión no tiene control por sitio web.

Para saber en qué perfil estás en Chrome, mira el ícono de avatar (la foto o la inicial) arriba a la derecha, junto al menú de tres puntos. Al pulsarlo ves los demás perfiles y puedes abrirlos.

### Instalar en Firefox

1. En el diálogo elige Firefox y pulsa **Abrir y copiar ruta**. Se abre `about:debugging#/runtime/this-firefox`. Si lo abres a mano, escribe `about:debugging` y pulsa «Este Firefox» en el menú izquierdo.
2. Pulsa «Cargar complemento temporal…».
3. En el selector, elige el archivo `manifest.firefox.json` de la carpeta de la extensión (no `manifest.json`). El diálogo copia su ruta completa.

Limitaciones:

- Firefox debe ser la versión 140 o superior.
- La carga es temporal: se pierde al cerrar Firefox y hay que repetirla en cada sesión. Para que sea permanente, Mozilla debe firmar la extensión; esa firma está pendiente.

### Estado de las pruebas

| Navegador | Página | Estado |
|---|---|---|
| Chrome | `chrome://extensions` | Probado en Chrome 157 (macOS). |
| Edge | `edge://extensions` | Sin probar. |
| Brave | `brave://extensions` | Sin probar. |
| Chromium | `chrome://extensions` | Sin probar. |
| Firefox | `about:debugging` | Sin probar; carga temporal; firma pendiente. |

### Navegador administrado por la organización

Si en `chrome://extensions` o en el menú de Chrome aparece «Administrado por tu organización», la empresa controla el navegador con políticas. Puede pasar que el modo de desarrollador esté bloqueado o no aparezca, que no se pueda cargar la extensión o que se desactive, o que la app no logre abrir la página de extensiones (ábrela a mano y usa la ruta copiada).

En ese caso, pide al equipo de TI que permita la extensión por política con su ID, `afjahbecgkkpbenpmgelpiceakiolikp`. Las políticas de Chrome que corresponden son `ExtensionInstallAllowlist` (permitir) y `ExtensionInstallForcelist` (instalar a la fuerza), y `DeveloperToolsAvailability` / `ExtensionDeveloperModeSettings` si el modo de desarrollador está bloqueado. La instalación forzada exige alojar la extensión en un servidor de actualizaciones o en la Chrome Web Store; la app no incluye hoy ese servidor ni un archivo de política listo.

La extensión no está en la Chrome Web Store; por eso se carga como «descomprimida».

### Llevar la extensión a otro equipo

**Descargar extensión (.zip)** guarda `control-impresion-extension.zip`. Es el mismo contenido que `SpoolGuard-extension-<versión>.zip` del release. Descomprímelo en el otro equipo y carga la carpeta resultante como en los pasos anteriores.

### Comprobar que funciona

1. En SpoolGuard, crea una regla que bloquee un sitio de prueba (por ejemplo, `ejemplo.cl`).
2. Espera hasta 1 minuto o pulsa **Actualizar reglas** en el popup.
3. Abre ese sitio y pulsa ⌘P / Ctrl+P o el botón imprimir de la página.
4. Debe aparecer «Impresión bloqueada por política». En el popup, «Este sitio» indica «Impresión bloqueada».

Las páginas que no son `http` o `https` (por ejemplo, `chrome://`) no se controlan. La extensión es una barrera de cortesía: un usuario con permisos en el navegador puede desactivarla.

### Modo Escritorio

Es el modo por defecto. La extensión habla con la app instalada en el mismo equipo.

| Estado de la conexión | Significado |
|---|---|
| «Conectada con la app» | Todo bien. «Las reglas se actualizan al instante.» |
| «Sin conexión con la app» | La app está cerrada. «Abre SpoolGuard. Se usan las últimas reglas (hace …).» |
| «Modo escritorio sin aplicar» | Elegiste Escritorio pero aún no se aplica. |

### Modo Servidor

Para equipos sin la app de escritorio, que imprimen por la cola del servidor (capítulo [9](09-servidor.md)).

1. En el panel del servidor, abre `/tokens.html` y crea un token de tipo «Extensión de navegador». Cópialo: se muestra una sola vez.
2. En el popup, pulsa **Servidor**.
3. Escribe la «Dirección del servidor», por ejemplo `https://servidor:8080`.
4. Pega el token en «Token de la extensión».
5. Pulsa **Guardar y conectar**. El navegador pide permiso para comunicarse con ese servidor (solo ese sitio): acéptalo. Aparece «Conectando…» y luego «Conectado.».
6. La tarjeta Conexión muestra «Conectado con el servidor».

Con `http://` los mensajes agregan «Aviso: con http el token viaja sin cifrar por la red.». Usa HTTPS.

En este modo no hace falta que la app esté instalada en el equipo: basta con cargar la extensión como se explica arriba. El token no es la contraseña de administrador: solo permite leer las reglas de sitios y avisar las impresiones. Se puede revocar en `/tokens.html`; crea uno por equipo.

### Qué pasa en un sitio bloqueado

1. Abre el sitio (por ejemplo, uno de la lista «Bloqueados»).
2. En el popup, «Este sitio» muestra «Impresión bloqueada» y «Regla: dominio bloqueado».
3. Al pulsar ⌘P / Ctrl+P o el botón imprimir de la página, aparece abajo a la derecha «Impresión bloqueada por política» y no se abre el diálogo de impresión.
4. Si después se desbloquea el sitio, la página muestra «Impresión desbloqueada. Recarga la página para reconectar con el agente de impresión.» con **Recargar** y **Cerrar**.

| «Este sitio» | Significado |
|---|---|
| «Impresión bloqueada» · «Regla: dominio bloqueado» | El dominio está en Bloqueados. |
| «Impresión bloqueada» · «Regla: no está en la lista de solo permitir» | Hay lista de solo permitir y el dominio no está. |
| «Impresión permitida» · «Sin regla que lo bloquee» | Ninguna regla lo bloquea. |
| «No aplica» · «Sin control en esta pestaña» | No es una página http(s). |

### Actualizar la extensión

En el popup, **Buscar actualización**:

- «Al día · vX.Y.Z»: no hay nada que hacer.
- «Hay una versión nueva: vX.Y.Z»:
  - Modo Escritorio: botón **Actualizar**; la app copia los archivos y la extensión se recarga («Actualizada a vX.Y.Z»).
  - Modo Servidor: botón **Descargar vX.Y.Z**; descomprime el zip sobre la carpeta de la extensión y pulsa Recargar en `chrome://extensions` (Firefox: `about:debugging`).

Al abrir una versión nueva de la app, esta también copia la carpeta actualizada de la extensión. Para que el navegador la use, pulsa **Recargar** (flecha circular) en la tarjeta «SpoolGuard Web» de `chrome://extensions`. Si instalaste desde un `.zip` en otro equipo, reemplaza la carpeta y recarga.

Las reglas se actualizan solas cada minuto en modo Escritorio y cada 30 segundos en modo Servidor.

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Escribe una dirección http(s) válida, p. ej. https://servidor:8080» | La dirección del servidor no es válida. |
| «Pega el token que creaste en el panel (/tokens.html).» | Falta el token. |
| «Token inválido o revocado» | El token no existe o se revocó en `/tokens.html`. |
| «No se pudo conectar con el servidor: dirección incorrecta, servidor apagado o red caída» | Revisa la dirección y que el servidor esté encendido. |
| «No se pudo conectar de forma segura: certificado no confiable o servidor inalcanzable» | Problema con el certificado HTTPS. |
| «Sin permiso para comunicarse con ese servidor.» | El navegador no concedió permiso para esa dirección. |
| «No se pudo abrir el navegador automáticamente…» | Abre la página de extensiones a mano y usa la ruta copiada. |
| «Sin conexión con la app» (insignia roja «!») | 1) Abre SpoolGuard: la conexión se registra al abrir la app. 2) Cierra todas las ventanas del navegador y ábrelo de nuevo. 3) En `chrome://extensions` revisa que el ID sea `afjahbecgkkpbenpmgelpiceakiolikp`; si es otro, se cargó una copia distinta: quítala y carga la carpeta de la app. 4) En Ajustes, revisa que tu navegador figure entre los registrados. Mientras tanto se usan las últimas reglas guardadas. |
| «El navegador ya estaba abierto: se usó su último perfil activo.» | La página de extensiones se abrió en el último perfil usado; cámbiate al perfil correcto si no es ese. |
| «Ruta (no se pudo copiar; cópiala manualmente)» | Copia la ruta del cuadro a mano. |
| «Esta extensión puede leer y cambiar datos del sitio» | Es normal. La extensión ejecuta un pequeño script en las páginas `http` y `https` para bloquear la impresión antes que la página. Solo compara el dominio con las reglas y no envía el contenido de las páginas fuera del equipo. |
| «Desactivar las extensiones en modo de desarrollador» (Chrome en Windows, al iniciar) | Pulsa **Cancelar** (o **Mantener**, según la versión) para conservar la extensión. Si ya se desactivó, actívala otra vez en `chrome://extensions`. |
| «Administrado por tu organización» | Ver «Navegador administrado por la organización». |
