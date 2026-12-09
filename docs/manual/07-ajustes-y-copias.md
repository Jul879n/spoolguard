# 7. Ajustes y copias de seguridad

Video de este capítulo:

https://github.com/user-attachments/assets/b16a45da-8b30-4151-b42a-dfac65eaa893

## Qué ves

La vista **Ajustes** se abre también con ⌘, (Ctrl+, en Windows y Linux). Tiene estas tarjetas:

### Comportamiento del control y Aplicación

![Tarjetas Comportamiento del control y Aplicación](img/ajustes-control.png)

| Campo | Valores | Por defecto | Qué hace |
|---|---|---|---|
| Trabajos sin datos suficientes | **Permitir** / **Bloquear** | Permitir | Qué hacer con un trabajo que llega sin nombre de documento. En el Registro su motivo es «Datos insuficientes». |
| Intervalo de revisión (s) | 1 a 60 | 1 | Cada cuánto se revisa la cola en reposo. Con trabajos en la cola se revisa cada 200 ms. |
| Notificar bloqueos | Interruptor | Encendido | Notificación del sistema «Impresión bloqueada» con «documento → impresora». |
| Notificar impresiones permitidas | Interruptor | Apagado | Notificación «Impresión permitida». |
| Iniciar con el sistema | Interruptor | Según el asistente | La app arranca oculta en la bandeja al encender el equipo. |
| Tema | **Claro** / **Oscuro** / **Sistema** | Sistema | Colores de la interfaz. |
| Contraseña de administrador | **Definir** / **Cambiar** | Sin contraseña | Ver más abajo. |

### Versión

![Tarjeta Versión](img/ajustes-version.png)

«SpoolGuard vX.Y.Z» y **Buscar actualización**. Estados y pasos: capítulo [1](01-instalacion.md#actualizar-desde-la-app).

### Protección previa a la impresión

![Tarjeta Protección previa](img/ajustes-proteccion.png)

Algunas aplicaciones (Word, por ejemplo) envían el trabajo sin retención: se imprimiría antes de poder evaluarlo. La protección previa hace esperar cada trabajo el veredicto de la app antes de enviarlo a la impresora.

| Sistema | Cómo funciona |
|---|---|
| macOS / Linux | Un filtro de CUPS en cada cola con control activo. Pide la contraseña de administrador una vez. |
| Windows | Un procesador de impresión de SpoolGuard en el spooler. Pide permiso de administrador (UAC) una vez; al actualizarlo puede reiniciar el servicio Spooler (los trabajos en cola se conservan). Si agregas una impresora, pulsa **Reparar**. |

Campos:

- **Estado**: «✓ Activa en N de N colas», «⚠ Activa en N de M colas» (faltan colas), «— Sin colas con filtros» (macOS/Linux) o «— Sin colas protegibles» (Windows) si no hay colas con control, o «— No aplica en este sistema».
- **Espera del veredicto (s)**: 1 a 600, por defecto 10. Fuera de ese rango aparece «La espera debe ser un número entero de segundos entre 1 y 600.».
- **Estricto: no imprimir si la app no responde**: apagado por defecto.
  - Apagado: «pasada la espera sin veredicto (o con la app cerrada) el trabajo se imprime, para no parar la oficina».
  - Encendido: si la app no da el veredicto a tiempo (o está cerrada), el trabajo no se imprime y queda retenido hasta que la app lo evalúe. Con la app cerrada nadie imprime en esas colas. En macOS y Linux la espera no tiene límite; en Windows conviene una espera larga (por ejemplo, 120 s).
- Botones: **Activar** (si falta alguna cola), **Reparar** (si ya están todas) y **Desactivar** (si hay al menos una protegida).

**Qué pasa con cada trabajo.** El trabajo espera el veredicto de la app dentro del sistema de impresión. Si la app lo bloquea, termina sin imprimir. Si lo permite, sigue su camino normal. Si no llega veredicto dentro de la espera configurada, depende del modo estricto:

| Estricto | macOS / Linux | Windows |
|---|---|---|
| Apagado (por defecto) | Pasada la espera, el trabajo se imprime. | Pasada la espera, el trabajo se imprime. Si la app sigue sin responder, los trabajos siguientes esperan solo 0,3 s, para no acumular demoras. |
| Encendido | La espera no tiene límite: el trabajo no se imprime ni se pierde, pero la cola queda ocupada y los demás trabajos de esa cola esperan detrás, hasta que la app dé el veredicto o alguien cancele el trabajo. | El trabajo no se imprime y queda retenido en la cola. Al volver la app lo evalúa: si lo permite se imprime; si lo bloquea, lo borra. |

Con el estricto encendido, si la app está cerrada nadie imprime en las colas protegidas (los trabajos quedan retenidos, no se pierden). Por eso viene apagado. Si lo usas, pon una espera larga (por ejemplo, 120 s) para no retener trabajos por una pausa breve de la app.

Solo esperan las colas con control activo: una cola protegida pero sin control deja pasar los trabajos de inmediato, también con el estricto encendido.

**Cuándo pulsar Reparar:**

- Agregaste una impresora o activaste el control en otra (el estado pasa a «⚠ Activa en N de M colas»; el botón dice **Activar**).
- Actualizaste SpoolGuard: **Reparar** actualiza la protección instalada por una versión anterior. En Windows, al actualizar el componente se reinicia el servicio Spooler; los trabajos en cola se conservan.
- Windows: la app la usa otra cuenta de Windows distinta de la que activó la protección. Pulsa **Reparar** desde esa cuenta para que pueda dar veredictos.

**Límites:**

- macOS y Linux: las colas sin controlador (PPD), por ejemplo colas «raw» creadas a mano, no se pueden proteger; quedan solo con la retención de cola.
- Windows: solo colas locales con el procesador estándar de Windows. No se tocan el fax, las colas con procesador de otro fabricante, las impresoras compartidas desde otro servidor ni las colas con controlador V4 (por ejemplo, «Microsoft Print To PDF»).
- No protege la impresión directa a la IP de la impresora (puerto 9100): eso se resuelve con filtro de IP, cortafuegos o VLAN (capítulo [6](06-inventario-y-red.md#impresión-directa)).
- Antes de desinstalar SpoolGuard, pulsa **Desactivar** (capítulo [1](01-instalacion.md#desinstalar)).

### Extensión de navegador

![Tarjeta Extensión de navegador](img/ajustes-extension.png)

Estado («✓ Extensión conectada (hace N s)», «⏳ Host registrado; falta cargar la extensión» o «— Sin navegador compatible»), la carpeta de la extensión y los botones **Abrir carpeta de la extensión**, **Abrir chrome://extensions**, **Descargar extensión (.zip)** e **Instalar en navegador…**. Capítulo [8](08-extension-navegador.md).

### Datos y Copia de seguridad

![Tarjetas Datos y Copia de seguridad](img/ajustes-copia.png)

- «Retención del registro (días)»: 1 a 3650, por defecto 90.
- «Archivo de copia»: **Exportar…** e **Importar…**.

### Enviar eventos al servidor

![Tarjeta Enviar eventos al servidor](img/ajustes-envio.png)

Apagado por defecto: los eventos se quedan solo en este equipo y no se abre ninguna conexión. Al activarlo se envían, desde ese momento, fecha, equipo, IP, usuario, impresora, documento, sitio, aplicación, decisión, motivo y estado de cada trabajo. Si el servidor no responde se acumulan y se reenvían después.

Campos: interruptor, **Dirección** (`https://servidor:8080`), **Token de equipo** (`sgm_…`, creado en el servidor, capítulo [9](09-servidor.md)) y **Guardar**. A la izquierda del botón se ve el estado: «Envío apagado» o «N pendientes · último envío fecha».

## Cómo se hace

### Definir la contraseña de administrador

![Diálogo de contraseña](img/contrasena.png)

1. Pulsa **Definir**.
2. Escribe la contraseña en «Nueva contraseña» y pulsa **Aceptar**.
3. Aparece «Contraseña actualizada» y el botón pasa a **Cambiar**.

Para cambiarla o quitarla, pulsa **Cambiar**: escribe la «Actual» y la «Nueva (vacía = quitarla)».

Con contraseña:

![Pantalla Acceso protegido](img/bloqueo.png)

- Al abrir la app aparece «Acceso protegido». Escribe la contraseña y pulsa **Entrar**.
- Si es incorrecta, aparece «Contraseña incorrecta».
- Cambiar reglas, ajustes, la pausa, importar o exportar archivos, instalar la extensión y borrar el registro exigen haber entrado con ella.
- La contraseña nunca va en las copias de seguridad.

### Activar la protección previa

1. Activa el control en al menos una impresora (capítulo [3](03-impresoras.md)).
2. En «Protección previa a la impresión», pulsa **Activar**.
3. Escribe la contraseña de administrador del equipo (macOS/Linux) o acepta el UAC (Windows).
4. Aparece «Protección activada» y el estado «✓ Activa en N de N colas».
5. Si después activas el control en otra impresora, el estado pasa a «⚠ Activa en N de M colas»: pulsa **Activar** de nuevo.

Para quitarla, pulsa **Desactivar** y confirma: «Se quitará la protección previa y las colas volverán a su configuración original. Los trabajos podrán salir sin esperar el veredicto de la app. ¿Continuar?». Aparece «Protección desactivada».

### Exportar una copia de seguridad

![Diálogo Exportar copia de seguridad](img/exportar-copia.png)

1. Pulsa **Exportar…**.
2. Marca qué incluir:
   - «Reglas y restricciones»: por impresora y globales.
   - «Parámetros»: control de desconocidos, intervalo, notificaciones, tema y retención.
   - «Registro de eventos»: con rango de fechas opcional («Registro desde», «hasta») y «Máx. eventos» (1 a 50 000, por defecto 10 000).
   - «Inventario de impresoras» (desmarcado por defecto).
   - «Bloqueo rápido» solo aparece en el panel del servidor.
3. Pulsa **Exportar…** y elige dónde guardar. El nombre sugerido es `spoolguard-copia-AAAA-MM-DD.spoolguard.json`.
4. Aparece «Guardado: ruta».

El archivo no lleva contraseña, tokens ni sesión: tras importarlo en otro equipo hay que definirlos de nuevo.

### Importar una copia de seguridad

![Vista previa de la importación](img/importar-copia.png)

1. Pulsa **Importar…** y elige el archivo `.spoolguard.json`.
2. Se abre «Importar copia de seguridad» con la vista previa: fecha de creación, equipo y versión de origen.
3. Cada categoría muestra qué cambiará:
   - Reglas: «N nuevas, N modificadas, N eliminadas, N sin cambios · regla global: …», y la lista de impresoras con su estado («nueva», «modificada», «igual», «eliminada»). «no existe en este equipo» marca impresoras que este equipo no tiene.
   - Parámetros: «campo: antes → después».
   - Registro: «N eventos a importar, N ya existen, N descartados».
   - Inventario: «N impresoras (solo informativo)»; no se importa.
4. Desmarca lo que no quieras importar («No se importará»).
5. Elige el modo:
   - **Combinar**: suma lo del archivo a lo actual (listas unidas; activación y modo del archivo).
   - **Reemplazar**: sustituye lo actual por lo del archivo; lo que no esté en él se elimina. En el registro indica cuántos eventos actuales se borrarán.
6. Pulsa **Importar**. Con **Reemplazar** se pide confirmar: «Reemplazar sustituye lo actual por lo del archivo. Se guarda una copia previa (config.json.bak). ¿Continuar?».
7. Aparece «Importación completada (N eventos)».

Antes de aplicar, la app guarda `config.json.bak`. Si algo falla, deja todo como estaba.

### Enviar los eventos a un servidor

1. En el panel del servidor, crea un token de tipo «Equipo (app de escritorio)» (capítulo [9](09-servidor.md)).
2. En **Dirección** escribe la dirección del servidor, por ejemplo `https://servidor:8080`.
3. Pega el token en **Token de equipo**.
4. Pulsa **Guardar**. Si la dirección empieza con `http://`, la app pregunta: «La dirección usa http:// (sin cifrar): el token viajaría en claro. ¿Guardar de todos modos?».
5. Activa el interruptor «Enviar eventos al servidor».
6. El estado muestra los pendientes y la hora del último envío.

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Contraseña actual incorrecta» | Al cambiar la contraseña, la actual no coincide. |
| «Elige al menos una categoría» | Marca algo antes de exportar. |
| «El archivo no contiene nada que importar.» | La copia está vacía. |
| «El archivo tiene errores y no se aplicó nada: …» | La copia está dañada o es de otro formato. Los errores aparecen en rojo en la vista previa. |
| «No hay nada que importar con las opciones elegidas» | Marca al menos una categoría. |
| «Archivo de reglas de una versión anterior» | La copia es del formato antiguo (solo reglas); se puede importar igual. |
| «La dirección del servidor debe empezar por http:// o https://» | Corrige la dirección. |
| «Falta el token de equipo» | Pega el token antes de activar el envío. |
| «La espera debe ser un número entero de segundos entre 1 y 600.» | Valor fuera de rango en «Espera del veredicto (s)»; no se guarda. |
| «La espera del veredicto debe ser un número de segundos entre 1 y 600.» | Valor fuera de rango al guardar los ajustes. |
| «No hay colas con control activo: activa el control en una impresora antes de instalar la protección» | macOS y Linux: pulsaste **Activar** sin ninguna impresora con control. |
| «No se concedió el permiso (¿se canceló la confirmación de administrador?)» | Windows: se canceló el UAC. Vuelve a pulsar **Activar** y acepta. |
| «Falta winguard.dll junto a la aplicación: reinstala SpoolGuard» | Windows: la instalación quedó incompleta. Reinstala con el `.msi`. |
