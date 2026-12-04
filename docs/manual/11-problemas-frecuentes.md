# 11. Problemas frecuentes

Cada entrada parte de un mensaje o de un síntoma, con su causa y la solución.

## «No hay colas con control activo: activa el control en una impresora antes de instalar la protección»

- **Causa (macOS y Linux):** pulsaste **Activar** (o **Activar protección** en el asistente) sin ninguna impresora con control. En estos sistemas la protección previa solo se instala en colas controladas.
- **Solución:** activa el interruptor de al menos una impresora en **Impresoras**, o la regla global con **Controlar todas las impresoras**. Luego vuelve a pulsar **Activar**.

## «Falta winguard.dll junto a la aplicación: reinstala SpoolGuard»

- **Causa (Windows):** falta el componente de la protección previa en la carpeta de la app; la instalación quedó incompleta o un antivirus lo quitó.
- **Solución:** reinstala SpoolGuard con el `.msi` y vuelve a pulsar **Activar** en «Protección previa a la impresión».

## «No se concedió el permiso (¿se canceló la confirmación de administrador?)»

- **Causa (Windows):** se canceló la confirmación de administrador (UAC) al activar o desactivar la protección previa, o la cuenta no tiene permiso de administrador.
- **Solución:** vuelve a pulsar el botón y acepta el UAC con una cuenta de administrador. Si la activación falla por otro motivo, la app muestra la línea de error que quedó en `C:\ProgramData\SpoolGuard\install.log`.

## «⚠ Activa en N de M colas»

- **Causa:** hay colas con control que aún no tienen la protección previa; por ejemplo, agregaste una impresora o activaste el control en otra después de activarla.
- **Solución:** en **Ajustes** → «Protección previa a la impresión», pulsa **Activar**. En macOS y Linux, una cola sin controlador (PPD) nunca queda protegida; en Windows tampoco las colas con controlador V4, como «Microsoft Print To PDF» (capítulo [7](07-ajustes-y-copias.md)).

## «Ya hay un descubrimiento en curso»

- **Causa:** pulsaste **Buscar impresoras en la red** mientras otra búsqueda seguía corriendo.
- **Solución:** espera a que termine o pulsa **Cancelar** y vuelve a empezar.

## «Demasiados intentos; espera N min»

- **Causa (panel del servidor):** 5 contraseñas equivocadas desde tu IP. El acceso se bloquea 15 minutos.
- **Solución:** espera los minutos que indica. Si no recuerdas la contraseña, revisa `CONTROL_ADMIN_PASSWORD` en la configuración del contenedor (capítulo [9](09-servidor.md)).

## «Contraseña actual incorrecta»

- **Causa:** al cambiar o quitar la contraseña de administrador, la «Actual» no coincide.
- **Solución:** escríbela de nuevo. Si la olvidaste en la app de escritorio, hay que borrar `password_hash` de `config.json` en la carpeta de datos con la app cerrada; eso deja la app sin contraseña.

## «✕ Bloqueado, pero salió impreso»

- **Causa:** el trabajo ya se estaba imprimiendo cuando la app lo canceló. Pasa con apps que envían el trabajo sin retención (Word, por ejemplo) cuando la protección previa no está activa. El motivo en el Registro termina con «(el trabajo ya se estaba imprimiendo al cancelarlo)» y la notificación dice «Impresión bloqueada que ya había salido».
- **Solución:** activa la protección previa en **Ajustes** (capítulo [7](07-ajustes-y-copias.md)). Así el trabajo espera el veredicto antes de salir hacia la impresora.

## Word imprime sin pasar por el control

- **Causa:** igual que el caso anterior. En macOS y Linux, Word envía cada trabajo pidiendo que no se retenga, lo que anula la retención de la cola: el trabajo empieza a procesarse de inmediato y puede llegar a la impresora antes de que la app lo evalúe.
- **Solución:** activa la protección previa en **Ajustes** → «Protección previa a la impresión» → **Activar** (pide la contraseña de administrador una vez). Comprueba que el estado diga «✓ Activa en N de N colas». Con ella, cada trabajo espera el veredicto de la app dentro de CUPS antes de enviar datos a la impresora. Si la cola de esa impresora no tiene controlador (PPD), no se puede proteger.

## Los trabajos tardan unos 10 segundos en imprimirse

- **Causa:** con la protección previa activa, si la app está cerrada o no responde, el trabajo espera el veredicto hasta la «Espera del veredicto (s)» (10 s por defecto) y luego se imprime. En Windows, después de esa espera los trabajos siguientes esperan solo 0,3 s durante un minuto. También pasa en Windows si desinstalaste SpoolGuard sin desactivar antes la protección: el primer trabajo de cada minuto espera 10 s.
- **Solución:** abre SpoolGuard (o activa «Iniciar con el sistema»). Si ya la desinstalaste en Windows, reinstálala, pulsa **Desactivar** en «Protección previa a la impresión» y vuelve a desinstalar.

## Nadie puede imprimir en una cola protegida

- **Causa:** el modo «Estricto: no imprimir si la app no responde» está encendido y la app está cerrada o no responde. Los trabajos quedan retenidos, no se pierden. En macOS y Linux, además, el primer trabajo ocupa la cola y los demás esperan detrás.
- **Solución:** abre SpoolGuard; al volver evalúa los trabajos retenidos. Si no necesitas el estricto, apágalo en **Ajustes** (capítulo [7](07-ajustes-y-copias.md)).

## «⚠ Esta impresora no admite retención por cola»

- **Causa:** la cola usa un puerto que no puede retener trabajos (en Windows, `PORTPROMPT:`, `XPSPort:` o `nul`, típicos de impresoras virtuales como «Imprimir a PDF»).
- **Solución:** en esas colas SpoolGuard no puede actuar. Si hace falta controlarlas, cambia el puerto de la cola o quítala.

## Trabajos con motivo «Datos insuficientes»

- **Causa:** el trabajo llegó sin nombre de documento, así que no hay con qué comparar las reglas.
- **Solución:** decide qué hacer con ellos en **Ajustes** → «Trabajos sin datos suficientes»: **Permitir** (por defecto) o **Bloquear**. En macOS y Linux, CUPS no informa la aplicación de origen: para reglas por aplicación conviene agregar también la extensión del documento (`*.docx`).

## La extensión no se conecta

| Síntoma | Qué revisar |
|---|---|
| «Sin conexión con la app» en el popup | Abre SpoolGuard. La extensión usa las últimas reglas mientras tanto. |
| «⏳ Host registrado; falta cargar la extensión» en Ajustes | Carga la extensión en el navegador (capítulo [8](08-extension-navegador.md)). |
| «— Sin navegador compatible» en Ajustes | No hay Chrome, Chromium, Edge ni Firefox instalados. |
| «Token inválido o revocado» (modo Servidor) | Crea un token nuevo en `/tokens.html` y pégalo en el popup. |
| «No se pudo conectar con el servidor: …» | Revisa la dirección, que el servidor esté encendido y la red. |
| La extensión aparece en otro perfil | Cada perfil del navegador necesita cargarla por separado. |

## Un trabajo bloqueado no aparece en el Registro

- **Causa:** el control de esa impresora está apagado, el control está en pausa o el trabajo se envió directo a la IP de la impresora sin pasar por la cola.
- **Solución:** revisa el interruptor en **Impresoras** y el estado de la barra lateral. Para la impresión directa, ver capítulo [6](06-inventario-y-red.md#impresión-directa).

## Todos los PC aparecen con la misma IP en el servidor

- **Causa:** hay NAT entre los PC y el servidor. El servidor solo ve la IP real del PC si no hay NAT en medio: con Docker en Mac (o con doble NAT) todos los trabajos llegan con la IP de la pasarela. Las reglas por IP no pueden distinguir equipos.
- **Solución:** corre el servidor en un equipo Linux, donde la IP de origen se conserva, y evita el doble NAT entre los PC y el servidor. Los compose publican el puerto IPP (631), el que usan los PC, en `IPP_BIND` (por defecto `0.0.0.0`). Otros problemas del servidor Docker: capítulo [9](09-servidor.md#solución-de-problemas).
