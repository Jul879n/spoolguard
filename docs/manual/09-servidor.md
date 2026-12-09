# 9. Servidor (panel web)

Video de este capítulo:

https://github.com/user-attachments/assets/bde79f75-a47f-47d5-b929-ddbdefa377df

## Qué ves

En modo servidor, SpoolGuard corre en un contenedor Docker con CUPS. Los PC imprimen a una cola IPP del servidor; el servidor retiene cada trabajo, lo evalúa con las mismas reglas y lo libera o lo cancela. Se administra desde un panel web con la misma interfaz que la app de escritorio. No hay que instalar nada en los PC que se bloquean.

```
PC / celulares ──IPP──▶ Servidor (CUPS + control-server) ──9100/IPP──▶ Impresora de red
                              │
                              └── Panel web (HTTPS) para reglas y registro
```

La protección previa va incluida: un trabajo no llega a la impresora antes de que el servidor lo evalúe. Si el servidor no responde en 10 segundos, el trabajo se imprime igual (salvo en modo estricto, ver «Variables»).

### Qué reglas aplican en el servidor

El servidor solo recibe de CUPS el usuario, la IP o equipo de origen y el nombre del documento.

| Regla | En servidor |
|---|---|
| IP / equipos | Sí |
| Aplicación | Solo si aparece en el nombre del documento (por ejemplo `*.docx`) |
| Sitio web | Solo con la extensión en modo Servidor (capítulo [8](08-extension-navegador.md)) |

No hay regla por usuario.

### Qué cubre y qué no

| Vía | La cubre | Cómo se salta |
|---|---|---|
| Red (IP, WiFi, Ethernet) compartida a otros PC | Servidor, con la impresora restringida a su IP | Cualquier equipo que alcance `IP:9100` si no hay filtro o cortafuegos |
| Celulares, AirPrint, Mopria | Servidor, si la impresora solo acepta al servidor | Impresión directa si la impresora acepta conexiones directas |
| USB | No aplica a este modo: usa la app de escritorio | — |
| Panel de la impresora, memoria USB, correo a impresora, WiFi Direct | Nada de software: se desactivan en la propia impresora | — |

Lista de verificación por impresora: desactiva USB, WiFi Direct, impresión por correo y AirPrint si no se usan; pon contraseña al panel de la impresora; acepta conexiones solo desde la IP del servidor; prueba desde otro equipo que `IP:9100` rechaza.

### Diferencias con la app de escritorio

| Elemento | Escritorio | Panel del servidor |
|---|---|---|
| Iniciar con el sistema, notificaciones | Sí | No (se ocultan) |
| Tarjeta Versión y actualización | Sí | No: se actualiza la imagen Docker |
| Tarjeta Extensión de navegador | Sí | No: la extensión se conecta con un token |
| Enviar eventos al servidor | Sí | No |
| Botón **Bloquear equipo** en Impresoras | No | Sí |
| Botón **Pausar impresora** en cada tarjeta | No | Sí |
| Columna «Equipo» en el Registro | No | Sí (ver más abajo) |
| «Bloqueo rápido» en las copias de seguridad | No | Sí |
| Asistente | Se abre solo la primera vez | No se abre solo; desde **Asistente**, el paso 1 dice «No aplica en este sistema.» |
| Tarjeta Protección previa | Sí | No: la protección va incluida en las colas del contenedor |
| Página de tokens `/tokens.html` | No | Sí |

## Cómo se hace

### Requisitos

- Docker Engine con el plugin Compose v2 (compruébalo con `docker compose version`).
- Una máquina con IP fija (VPS, Proxmox, un PC siempre encendido). El contenedor corre sin root.
- Impresoras de red con puerto 9100 (`socket://`) o IPP. USB no aplica a este modo.
- La impresora debe aceptar conexiones solo desde el servidor (ver «Restringir la impresora al servidor»).

### Levantar el servidor

La imagen se publica en `ghcr.io/jul879n/spoolguard` (`latest` y una etiqueta por versión).

```
curl -O https://raw.githubusercontent.com/Jul879n/spoolguard/main/deploy/compose.ghcr.yml
export CONTROL_ADMIN_PASSWORD='una-clave-larga'
export PRINTERS='Contabilidad=socket://192.168.10.40:9100;Bodega-Etiquetas=socket://192.168.10.45:9100'
docker compose -f compose.ghcr.yml up -d
curl -s http://127.0.0.1:8080/healthz
```

- `healthz` responde cuando el servidor está listo (al arrancar, la comprobación de salud espera hasta 15 s).
- `PRINTERS` crea una cola por cada `Nombre=uri`, separadas por `;`. El nombre no puede llevar espacios, `/` ni `#`.
- Panel: `http://127.0.0.1:8080`. Por defecto escucha solo en el propio servidor; para abrirlo a la red usa el compose con HTTPS (ver «Abrir el panel a la red con HTTPS»).
- Cola para los PC: `ipp://SERVIDOR:631/printers/<cola>`.
- Para fijar una versión: `SPOOLGUARD_TAG=0.2.0 docker compose -f compose.ghcr.yml up -d`.

### Archivos compose

| Archivo | Uso |
|---|---|
| `deploy/compose.ghcr.yml` | Servidor con la imagen publicada. Punto de partida. |
| `deploy/compose.proxy.yml` | Igual, con Caddy delante para servir el panel por HTTPS. |
| `deploy/compose.secrets.yml` | Contraseña de administrador desde un archivo (Docker secrets). |
| `deploy/.env.example` | Variables de ejemplo: copiar a `deploy/.env`. |

En vez de exportar las variables, puedes copiar `.env.example` a `.env` y completar `CONTROL_ADMIN_PASSWORD` (si queda vacía, `up` falla). Luego:

```
docker compose -f deploy/compose.ghcr.yml --env-file deploy/.env up -d
```

### Variables

| Variable | Efecto |
|---|---|
| `CONTROL_ADMIN_PASSWORD` | Contraseña de administrador. Obligatoria en los compose. Solo se usa si aún no hay una guardada; después se cambia en Ajustes (mínimo 8 caracteres). |
| `CONTROL_ADMIN_PASSWORD_FILE` | Ruta de un archivo con la contraseña (Docker secrets). Evita dejarla a la vista en `docker inspect`. |
| `PRINTERS` | Colas a crear al arrancar: `Nombre=uri;Nombre2=uri2`. Sin espacios, `/` ni `#` en el nombre. |
| `PANEL_BIND` | Interfaz donde se publica el panel (8080). Por defecto `127.0.0.1`. El panel habla HTTP plano: para abrirlo a la red usa HTTPS con proxy. |
| `IPP_BIND` | Interfaz donde se publica IPP (631). Por defecto `0.0.0.0`: es el servicio que usan los PC; limítalo con una IP o con el cortafuegos. |
| `CONTROL_TRUST_PROXY=1` | Toma la IP del cliente de `X-Forwarded-For`. Solo detrás de tu proxy; **no publiques el 8080** con esta opción, porque quien llegue directo podría falsificar su IP. |
| `CONTROL_RELEASE_ON_EXIT=1` | Libera las colas al detener el servidor. Por defecto quedan retenidas: los trabajos esperan al servidor y nada se imprime sin control. |
| `SPOOLGUARD_VERDICT_TIMEOUT` | Segundos que se espera la decisión del servidor antes de seguir sin ella (1 a 600, por defecto 10; un valor inválido se ignora con aviso). |
| `SPOOLGUARD_STRICT=1` | Modo estricto: sin decisión a tiempo el trabajo **no se imprime** (queda retenido y el servidor lo evalúa). Por defecto apagado. |
| `SPOOLGUARD_TAG` | Etiqueta de la imagen en los compose (por defecto `latest`). |

### Agregar o probar una impresora a mano

Las colas se reconstruyen en cada arranque a partir de `PRINTERS`: lo que no esté ahí se pierde. Para agregar una a mano y probarla:

```
docker compose -f deploy/compose.ghcr.yml exec control lpadmin -p Bodega -E -v spoolguard:socket://192.168.1.51:9100 -m raw -o printer-is-shared=true
docker compose -f deploy/compose.ghcr.yml exec control lpstat -p
```

El prefijo `spoolguard:` activa la protección previa. Para dejarla fija, agrégala a `PRINTERS`. Luego, en el panel → **Impresoras**, activa el control de la cola.

### Restringir la impresora al servidor

Paso obligatorio. En el panel de la impresora (filtro de IP) o en el cortafuegos o VLAN, permite los puertos 9100, 515 y 631 **solo desde la IP del servidor**. Los pasos para cada opción (filtro de IP, pf, ufw, iptables, Windows Defender Firewall y VLAN) están en el capítulo [6](06-inventario-y-red.md), sección «Impresión directa»: donde allí dice «PC compartidor», usa la IP del servidor.

Comprobación, desde otro equipo:

```
nc -vz IP_IMPRESORA 9100
```

Debe fallar. Si se conecta, quien imprima directo a la impresora se salta el control.

### Abrir el panel a la red con HTTPS

`deploy/compose.proxy.yml` agrega Caddy, que obtiene el certificado solo y sirve el panel. Requiere un dominio que apunte al servidor y los puertos 80 y 443 abiertos. Este compose usa el archivo `Caddyfile` de la misma carpeta `deploy/`.

```
export PANEL_DOMAIN=panel.ejemplo.cl
docker compose -f deploy/compose.proxy.yml up -d
```

En ese archivo el panel **no se publica**: solo Caddy lo alcanza por la red interna, y se activa `CONTROL_TRUST_PROXY=1` para registrar la IP real del cliente. IPP (631) se publica igual que en el compose base.

### Contraseña desde un archivo

`deploy/compose.secrets.yml` lee la contraseña de `deploy/admin_password.txt`. El contenedor corre como uid 1000: el archivo debe ser legible por él (`644`, o `chown 1000`).

```
printf '%s' 'una-clave-larga' > deploy/admin_password.txt && chmod 644 deploy/admin_password.txt
docker compose -f deploy/compose.secrets.yml up -d
```

Si el contenedor no puede leer el archivo, el servidor genera una contraseña aleatoria sin avisar en pantalla: búscala en `docker compose logs control`.

### Entrar al panel

1. Abre la dirección del panel. Aparece «Acceso protegido».
2. Escribe la contraseña y pulsa **Entrar**.

De dónde sale la contraseña, en orden:

1. La guardada en el servidor, si ya se cambió desde Ajustes.
2. `CONTROL_ADMIN_PASSWORD` o el archivo de `CONTROL_ADMIN_PASSWORD_FILE`.
3. Si no hay ninguna, el servidor genera una aleatoria y la muestra una vez en `docker compose logs control`.

- Con una contraseña equivocada aparece «Contraseña incorrecta».
- Tras 5 intentos fallidos desde una IP, se bloquea 15 minutos: «Demasiados intentos; espera N min».
- La sesión dura 12 horas. El panel no tiene botón para cerrar sesión.

### Conectar los PC

| Sistema | Cómo agregar la impresora del servidor |
|---|---|
| macOS / Linux | `lpadmin -p Contabilidad -E -v ipp://SERVIDOR:631/printers/Contabilidad -m raw` |
| Windows | `Add-Printer -Name "Contabilidad (controlada)" -DriverName "Generic / Text Only" -PortName "http://SERVIDOR:631/printers/Contabilidad"` (requiere «Cliente de impresión de Internet»; para una impresora real, el controlador del fabricante). |

- El controlador lo pone el PC: el servidor no convierte documentos (cola RAW).
- Probado: Linux y Windows 10 con «Generic / Text Only». No probado: macOS como cliente (es la misma orden de CUPS que en Linux), el controlador real de un fabricante y «Microsoft IPP Class Driver».
- La IP de origen que ve el servidor es la del PC solo si no hay NAT en medio. Con Docker en Mac (o doble NAT) todos los PC aparecen con la misma IP y las reglas por IP no distinguen equipos; en un servidor Linux sí se conserva.

Luego, en el panel → **Impresoras**, activa el control de la cola.

### Bloquear un equipo al instante

1. En **Impresoras**, pulsa **Bloquear equipo**.
2. Escribe la IP o el nombre del equipo en «IP o nombre del equipo a bloquear (efecto inmediato):» y acepta.
3. Aparece «Equipo bloqueado: 172.30.0.21».
4. El equipo queda como regla de IP en la regla global, en modo bloqueo. Sus trabajos aparecen en el Registro como «✕ Bloqueado» con «Global · IP: 172.30.0.21».

Para desbloquearlo: **Reglas** → «★ Todas las impresoras (global)» → ✕ en el chip de esa IP. No hay botón de desbloqueo en Impresoras.

### Pausar una impresora

En la tarjeta de la impresora, pulsa **Pausar impresora**. El botón cambia a **Reanudar**. Queda anotado en el Registro como aviso de bloqueo rápido.

### Ver qué equipo imprimió

| Columna del Registro | Trabajos que llegan por la cola del servidor | Eventos enviados por una app de escritorio |
|---|---|---|
| Origen | IP del PC que imprimió (por ejemplo `172.30.0.21`) | IP del PC |
| Equipo | Nombre del servidor | Etiqueta del token de equipo |

Para ver qué PC imprimió por la cola del servidor, mira la columna «Origen» o busca la IP en «Buscar…». En Quién imprimió qué, agrupar por **Equipo** separa los eventos de cada app de escritorio conectada y los del propio servidor.

### Tokens para la extensión y para la app de escritorio

1. Abre `http://SERVIDOR:8080/tokens.html` (con la sesión del panel). No hay enlace desde Ajustes.
2. Escribe una «Etiqueta» (por ejemplo «Extensión · PC Caja») y elige el tipo:
   - «Extensión de navegador»: para el popup de la extensión en modo Servidor (capítulo [8](08-extension-navegador.md)).
   - «Equipo (app de escritorio)»: para «Enviar eventos al servidor» (capítulo [7](07-ajustes-y-copias.md)). Solo puede enviar eventos, no leerlos.
3. Pulsa **Crear token**. Aparece «Token creado: cópialo ahora» y el botón **Copiar**. No se podrá volver a ver.
4. La tabla lista Etiqueta, Tipo, Creado y Último uso. **Revocar** lo anula tras confirmar.
5. **Volver al panel** regresa al panel.

### Copias de seguridad en el panel

Igual que en escritorio (capítulo [7](07-ajustes-y-copias.md)), con dos diferencias:

- **Exportar…** descarga el archivo con el navegador.
- **Importar…** abre el selector de archivos del navegador.
- Aparece además la categoría «Bloqueo rápido»: equipos bloqueados e impresoras pausadas.

### Respaldar los datos del servidor

Todo el estado está en el volumen `control-data` (`/data`): `config.json`, `events.db`, `managed.json` y `quick.json`.

```
# respaldo
docker run --rm -v control-data:/data -v "$PWD":/backup alpine tar czf /backup/spoolguard-data.tgz -C /data .
# restauración (con el servidor detenido)
docker run --rm -v control-data:/data -v "$PWD":/backup alpine sh -c "cd /data && tar xzf /backup/spoolguard-data.tgz"
```

El nombre real del volumen lleva el prefijo del proyecto: búscalo con `docker volume ls` (por ejemplo `deploy_control-data`). Las reglas también se exportan desde el panel (ver «Copias de seguridad en el panel»).

### Actualizar el servidor

```
docker compose -f compose.ghcr.yml pull
docker compose -f compose.ghcr.yml up -d
```

Los datos se conservan en el volumen `control-data`. Con `latest` se toma la última versión; si fijaste `SPOOLGUARD_TAG`, cambia la etiqueta.

### Límites

- El servidor debe estar encendido para imprimir. Si está detenido, las colas quedan retenidas (salvo con `CONTROL_RELEASE_ON_EXIT=1`).
- Quien pueda administrar el panel puede cambiar las reglas: protégelo con una contraseña fuerte y HTTPS.
- Un cliente CUPS (`lp`, o una cola `ipp://` de otro servidor CUPS) que pida `-o job-hold-until=no-hold` puede imprimir sin evaluarse. Lo mitigan el acceso controlado a la red del servidor y revisar el Registro.
- Un trabajo que el servidor no puede leer (tras 3 intentos) se registra con el motivo «No se pudo leer el trabajo (política de desconocidos)» y se resuelve con la opción «Trabajos sin datos suficientes».

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Contraseña incorrecta» | Contraseña equivocada. |
| «Demasiados intentos; espera N min» | 5 intentos fallidos desde tu IP. |
| «Equipo bloqueado: X» | El equipo X quedó bloqueado en todas las impresoras. |
| «Token creado: cópialo ahora» | Copia el token: no se volverá a mostrar. |

## Solución de problemas

| Síntoma | Qué mirar |
|---|---|
| `define CONTROL_ADMIN_PASSWORD` al hacer `up` | La variable es obligatoria en los compose: expórtala o ponla en `.env`. |
| El panel no abre desde otro equipo | Por defecto escucha solo en `127.0.0.1`. Usa el compose con proxy o define `PANEL_BIND`. |
| El contenedor queda `unhealthy` | Revisa `docker compose logs control`. Si aparece `entrypoint: cupsd no arrancó`, hay un problema de permisos del volumen. |
| La cola no aparece | `docker compose logs control \| grep entrypoint`; revisa el formato `Nombre=uri` y que el nombre no tenga espacios. |
| Un PC imprime pero no se registra ni se controla | Comprueba que el control de la impresora esté activo en **Impresoras** y que el PC imprima por la cola del servidor, no directo a la IP. |
| Todos los PC aparecen con la misma IP | Probable NAT entre ellos y el servidor (pasa con Docker en Mac): las reglas por IP no distinguen equipos. |
| Los trabajos esperan y no salen | Con el servidor detenido las colas quedan retenidas (por diseño). Arráncalo, o usa `CONTROL_RELEASE_ON_EXIT=1`. |
| No sabes la contraseña inicial | Si no definiste variable ni archivo, el servidor la generó y la mostró una sola vez en `docker compose logs control`. |
