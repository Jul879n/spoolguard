# 6. Inventario y red

Video de este capítulo:

https://github.com/user-attachments/assets/b652bc28-6e3d-412d-8cfd-685ffb81236d

## Qué ves

![Vista Inventario](img/inventario.png)

La vista **Inventario** lista todas las colas del sistema con sus datos técnicos. Mientras lee, dice «Leyendo impresoras y puertos…». Arriba están **Actualizar** y **Exportar CSV**.

| Columna | Contenido |
|---|---|
| Nombre | Nombre de la cola. |
| Modelo / driver | Lo que informa el controlador. |
| Puerto / URI | Dirección de la cola, sin usuario ni contraseña. |
| Conexión | Ver la tabla siguiente. |
| IP / host | Dirección del dispositivo si es de red. |
| Compartida | «Sí», «No» o «—». |
| Estado | «✓ Conectada», «⏳ Imprimiendo», «⏸ Detenida», «✕ Desconectada» o «? Desconocido». |
| Retención | «Sí» si la cola puede retener trabajos; «No» (en amarillo) si no. |
| Control | «✓ Activo» si tiene control propio o la regla global está activa; «— Sin control» si no. |

| Valor de «Conexión» | Significado |
|---|---|
| USB | Conectada por USB. |
| Red (socket 9100) | Envío directo al puerto 9100 (`socket://`). |
| Red (IPP) | Protocolo IPP (`ipp://`, `ipps://`). |
| Red (LPD) | Protocolo LPD (`lpd://`). |
| Red (WSD) | Servicios web para dispositivos (Windows). |
| Red | De red, sin protocolo identificado. |
| Compartida (SMB) | Impresora compartida de otro equipo. |
| Archivo | Imprime a archivo. |
| Local (serie/paralelo) | Puerto serie o paralelo. |
| Desconocido | El sistema no lo informa. |

«—» significa que el sistema no entrega ese dato. El inventario también se puede incluir en la copia de seguridad (capítulo [7](07-ajustes-y-copias.md)).

## Cómo se hace

### Exportar el inventario

Pulsa **Exportar CSV**. Se guarda `inventario-impresoras.csv` con las columnas `nombre`, `modelo_driver`, `puerto_uri`, `tipo_conexion`, `ip_host`, `compartida`, `estado`, `retencion_soportada` y `control_activo`.

### Buscar impresoras en la red

![Resultado de la búsqueda en la red](img/inventario-red.png)

La tarjeta «Impresoras en la red» es opcional. Solo prueba las subredes que escribas:

- Una conexión TCP a los puertos 9100, 515 y 631 de cada dirección, y una consulta IPP si el 631 responde. No usa SNMP ni envía datos de impresión.
- Máximo un /24 por rango, 512 direcciones por búsqueda, 8 a la vez.
- Cada búsqueda queda en el Registro como aviso, con quién la inició y el rango.

1. Escribe las subredes, separadas por coma: por ejemplo `192.168.10.0/24`.
2. Pulsa **Guardar rangos** para recordarlas («Rangos guardados»).
3. Si el rango no es privado (no empieza con 10., 172.16–31. o 192.168.), marca «Confirmo que el rango no es una red privada y quiero probarlo (solo si estás autorizado)».
4. Pulsa **Buscar impresoras en la red**. Aparece una barra de progreso y «Buscando… N de M pruebas (H direcciones).».
5. Para detenerla, pulsa **Cancelar**.
6. Al terminar ves el resumen, por ejemplo «3 dispositivos con puertos de impresión abiertos, 1 sin cola controlada (riesgo de impresión directa). Iniciado por admin (escritorio).».

| Columna del resultado | Contenido |
|---|---|
| IP | Dirección del dispositivo. |
| Puertos | Puertos abiertos (9100, 515, 631). |
| Identificación (IPP) | Modelo y nombre si respondió IPP; si no, «No respondió IPP». |
| Gestión | «✓ Cola controlada», «⚠ Cola sin control» o «✕ Sin control (impresión directa)», con el nombre de la cola. |
| Explicación | Qué significa y qué hacer. |

- «✓ Cola controlada»: hay una cola con control hacia esa IP, pero la impresora sigue aceptando conexiones directas. Restringe en la impresora o en el cortafuegos que solo este equipo pueda conectarse.
- «⚠ Cola sin control»: existe una cola hacia ese dispositivo con el control apagado. Actívalo (capítulo [3](03-impresoras.md)).
- «✕ Sin control (impresión directa)»: ninguna cola apunta a esa IP. Cualquier equipo de la red puede imprimir directo, sin pasar por SpoolGuard.

**Exportar CSV**, bajo la tabla, guarda `impresoras-en-la-red.csv`.

### Impresión directa

SpoolGuard controla las colas, no la red. Retiene los trabajos en la cola del equipo que comparte la impresora (CUPS en macOS/Linux, spooler en Windows) y los libera o cancela según las reglas. Quien imprima directo a la IP de la impresora (puertos 9100, 515 o 631) nunca pasa por esa cola y se salta el control. Se evita con el filtro de IP de la impresora, el cortafuegos o una VLAN que solo permita al equipo de SpoolGuard (o al servidor) conectarse a la impresora.

Antes de empezar, dale a la impresora una IP fija (reserva DHCP en el router o IP estática en la impresora), para que las reglas no queden obsoletas.

En los ejemplos, reemplaza:

| Ejemplo | Significa |
|---|---|
| `192.168.1.50` | IP de la impresora. |
| `192.168.1.10` | IP del PC que comparte la impresora (el que ejecuta SpoolGuard, el «PC compartidor»). |
| `192.168.1.0/24` | Red local. |

| Puerto | Protocolo |
|---|---|
| 9100 | RAW/JetDirect |
| 515 | LPD |
| 631 | IPP |

La aplicación real de las reglas de cortafuegos (macOS, Linux y Windows) y de los comandos para compartir una impresora concreta no se ha probado: pruébalos en un equipo de pruebas antes de desplegarlos.

#### Opción 1: filtro de IP en la impresora

Muchas impresoras de red traen una página de administración con una lista de IP permitidas (a veces llamada «IP filter», «Access control» o «Allowed hosts»).

1. Abre `http://192.168.1.50` en un navegador.
2. Busca la sección de red, seguridad o control de acceso.
3. Permite solo la IP del PC compartidor y guarda.

No todas las impresoras tienen este filtro (por ejemplo, de la TSC TH240 no consta): revísalo en su manual o en su panel. Si no existe, usa el cortafuegos o una VLAN. Si el panel pide contraseña, cambia la de fábrica.

#### Opción 2: cortafuegos

Puedes aplicar reglas en dos lugares:

- **En cada PC cliente:** bloquea la salida hacia la impresora, así no puede imprimir directo.
- **En el router o cortafuegos de la red** (lo más robusto, cubre también los equipos sin SpoolGuard): permite el tráfico hacia la impresora solo desde la IP del PC compartidor y bloquea el resto. La sintaxis depende del equipo.

No apliques el bloqueo de salida en el PC compartidor: ahí debe quedar permitido.

**macOS (pf).** pf viene desactivado por defecto. Se usa un anchor propio para no tocar el resto de `/etc/pf.conf`.

1. Crea el archivo `/etc/pf.anchors/cl.cohasa.impresion` con:

   ```
   block drop out quick proto tcp from any to 192.168.1.50 port { 9100, 515, 631 }
   ```

2. Agrega al final de `/etc/pf.conf`:

   ```
   anchor "cl.cohasa.impresion"
   load anchor "cl.cohasa.impresion" from "/etc/pf.anchors/cl.cohasa.impresion"
   ```

3. Carga y activa:

   ```
   sudo pfctl -n -f /etc/pf.conf     # solo valida la sintaxis, no aplica
   sudo pfctl -f /etc/pf.conf
   sudo pfctl -e
   sudo pfctl -a cl.cohasa.impresion -s rules   # ver reglas cargadas
   ```

pf no se activa solo tras reiniciar (se necesita un LaunchDaemon que ejecute `pfctl -e -f /etc/pf.conf`), y las actualizaciones de macOS pueden reemplazar `/etc/pf.conf`. En redes administradas es más simple aplicar la restricción en el router.

**Linux con ufw**, en cada PC cliente:

```
sudo ufw deny out to 192.168.1.50 port 9100 proto tcp
sudo ufw deny out to 192.168.1.50 port 515 proto tcp
sudo ufw deny out to 192.168.1.50 port 631 proto tcp
sudo ufw status numbered
```

**Linux con iptables:**

```
sudo iptables -A OUTPUT -d 192.168.1.50 -p tcp -m multiport --dports 9100,515,631 -j REJECT
sudo iptables -L OUTPUT -n --line-numbers
```

Las reglas de iptables se pierden al reiniciar salvo que las persistas (por ejemplo con `iptables-persistent`/`netfilter-persistent` en Debian/Ubuntu).

En el PC compartidor con Linux, si usa ufw y comparte la cola por IPP, permite la entrada solo desde la red local:

```
sudo ufw allow from 192.168.1.0/24 to any port 631 proto tcp
```

**Windows (Windows Defender Firewall)**, en cada PC cliente, desde un símbolo del sistema como administrador:

```
netsh advfirewall firewall add rule name="Bloquear impresion directa" dir=out action=block protocol=TCP remoteip=192.168.1.50 remoteport=9100,515,631
netsh advfirewall firewall show rule name="Bloquear impresion directa"
```

Para quitarla:

```
netsh advfirewall firewall delete rule name="Bloquear impresion directa"
```

Si hay dominio, estas reglas se pueden distribuir por directiva de grupo (GPO).

#### Opción 3: VLAN

Es la opción más sólida para impedir la impresión directa desde equipos sin SpoolGuard. Requiere un switch administrable y un router con ACL; el procedimiento depende de la marca.

1. Crea una VLAN de impresión y coloca en ella la impresora y el PC compartidor.
2. En el router o switch capa 3, permite el tráfico hacia la VLAN de impresión solo desde la IP del PC compartidor (puertos 9100, 515 y 631) y bloquea el resto.
3. Los clientes imprimen a la cola compartida del PC compartidor (ver abajo), que sí queda accesible desde la red local (puerto 631 en CUPS; SMB en Windows).

### Compartir la cola desde el PC con SpoolGuard

Así los demás equipos imprimen a través de la cola controlada, no directo a la impresora.

**macOS / Linux (CUPS):**

```
sudo cupsctl --share-printers
```

Para compartir una impresora concreta:

```
sudo lpadmin -p NOMBRE_IMPRESORA -o printer-is-shared=true
lpstat -p -l
```

Para que solo la red local llegue al puerto 631, combínalo con la regla de entrada de ufw de arriba. **No** uses `cupsctl --remote-any`: permite el acceso desde internet.

Los clientes agregan la impresora por IPP: `ipp://192.168.1.10:631/printers/NOMBRE_IMPRESORA`.

**Windows:** Panel de control > Dispositivos e impresoras > clic derecho en la impresora > Propiedades de impresora > pestaña «Compartir» > marca «Compartir esta impresora» y dale un nombre. Alternativa en PowerShell como administrador:

```
Set-Printer -Name "NOMBRE_IMPRESORA" -Shared $true -ShareName "NOMBRE_COMPARTIDO"
```

Los clientes se conectan a `\\192.168.1.10\NOMBRE_COMPARTIDO`.

### Límites del control por red

- **Administradores locales:** quien sea administrador de su PC puede desinstalar SpoolGuard, cambiar el cortafuegos o quitar la retención. Usa cuentas estándar para los usuarios y reserva la cuenta de administrador al técnico. La contraseña de administrador de SpoolGuard (capítulo [7](07-ajustes-y-copias.md)) protege los cambios hechos desde la interfaz, pero no impide que un administrador del sistema desinstale la app.
- **Equipos sin SpoolGuard:** teléfonos, tabletas y PC sin la app solo se controlan si imprimen a través de la cola del PC compartidor; el resto se bloquea únicamente con cortafuegos o VLAN.
- **PC compartidor encendido:** si está apagado, suspendido o sin sesión de usuario iniciada, nadie imprime. En macOS la app solo controla mientras haya una sesión iniciada. Configura el inicio de sesión automático y desactiva la suspensión en ese PC.
- Las reglas de cortafuegos locales se pueden quitar con privilegios de administrador; la restricción en el router o la VLAN no depende del PC del usuario.

### Detección de impresión directa (mejor esfuerzo)

Tarjeta «Detección de impresión directa (mejor esfuerzo)», apagada por defecto:

- Cada cierto tiempo consulta por IPP los contadores de las impresoras de red que tienen cola en este equipo.
- Si el contador sube sin trabajos liberados por SpoolGuard, anota «Impresión directa sospechosa» en el Registro.
- No identifica al usuario. Si la impresora no expone contadores por IPP figura como «no verificable». No se ha probado con impresoras reales.

1. Pulsa el interruptor «Activar detección».
2. Ajusta «Intervalo (segundos, 30 a 86400)» (por defecto 300).
3. Pulsa **Guardar**. Aparece «Guardado».

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Ya hay un descubrimiento en curso» | Espera a que termine o pulsa **Cancelar**. |
| «no hay subredes configuradas: indica al menos un rango (por ejemplo 192.168.1.0/24)» | Escribe una subred. |
| «"X": el prefijo debe ser /24 a /32 (máx. 256 direcciones por rango)» | Rango demasiado grande. Divídelo en varios /24. |
| «"X" es un rango público: requiere confirmación explícita» | Marca la casilla de confirmación si estás autorizado. |
| «demasiados hosts (máx. 512 por consulta)» | Busca menos rangos a la vez. |
| «Ningún dispositivo respondió en los rangos indicados.» | No hay puertos de impresión abiertos en esas direcciones. |
