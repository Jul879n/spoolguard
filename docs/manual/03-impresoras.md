# 3. Impresoras

Video de este capítulo:

https://github.com/user-attachments/assets/77d8b6fd-305b-4123-9870-3a61c1133702

## Qué ves

![Vista Impresoras](img/impresoras.png)

La vista **Impresoras** muestra una tarjeta por cada cola de impresión del sistema. Se actualiza sola cada 5 segundos mientras está abierta; el botón **Actualizar** la refresca al instante y muestra «Impresoras actualizadas». Si el sistema no tiene colas, dice «No se encontraron impresoras en el sistema.».

### La tarjeta de una impresora

- Ícono y tipo de conexión: «USB», «Red (Ethernet/WiFi)», «WiFi», «Compartida» u «Otra», seguido de la dirección de la cola (por ejemplo `ipp://192.168.10.40/ipp/print`).
- Interruptor a la derecha: activa o apaga el control propio de esa impresora.
- Insignias, de izquierda a derecha:

| Insignia | Significado |
|---|---|
| «✓ Conectada» | La impresora responde y está lista. |
| «⏳ Imprimiendo» | Está imprimiendo un trabajo. |
| «⏸ Detenida» | La cola está detenida en el sistema. |
| «✕ Desconectada» | El sistema no la encuentra. |
| «? Desconocido» | El sistema no informa su estado. |
| «✕ Modo bloqueo» | Control propio activo; bloquea lo que coincide con sus reglas. |
| «✓ Modo permitir» | Control propio activo; solo deja pasar lo que coincide. |
| «⏸ Pausado» | Control propio activo, pero el control general está en pausa. |
| «— Sin control» | Ni la impresora ni la regla global la controlan: todo sale sin evaluar. |
| «Global · N» | Cuántas reglas de la regla global aplican (verde si la global está activa). |
| «Propias · N» | Cuántas reglas propias tiene esta impresora (sin contar las suspendidas). |

- Si la regla global está activa y la impresora no tiene control propio, no se muestra insignia de modo: la cubre «Global · N».
- «⚠ Esta impresora no admite retención por cola» aparece en colas que no pueden retener trabajos (por ejemplo, puertos `PORTPROMPT:`, `XPSPort:` o `nul` en Windows). En esas colas el control no puede actuar.

### Reglas que aplican

![Reglas que aplican desplegadas](img/impresoras-reglas-que-aplican.png)

El botón «Reglas que aplican (N)» despliega las reglas que se evalúan en esa impresora:

- Cada regla lleva su ícono (aplicación, sitio o IP) y su origen: «Global» o «Propia».
- Las suspendidas aparecen atenuadas y con «· suspendida».
- Sin reglas, dice «Sin reglas que apliquen.».

El panel queda abierto aunque la vista se actualice.

### La barra lateral

- «✓ Control activo» o «⏸ Control en pausa».
- **Pausar control** / **Reanudar control**.
- «N impresoras · N controladas»: una impresora cuenta como controlada si tiene control propio o si la regla global está activa.

## Cómo se hace

### Activar el control en una impresora

1. En la tarjeta, pulsa el interruptor.
2. El interruptor pasa a azul y aparece «✕ Modo bloqueo» (modo por defecto).
3. Define sus reglas en **Reglas** eligiendo esa impresora (capítulo [4](04-reglas.md)).

Desde ese momento los trabajos nuevos de esa cola nacen retenidos y la app los evalúa uno por uno.

### Pausar todo el control

1. Pulsa **Pausar control** en la barra lateral.
2. El estado cambia a «⏸ Control en pausa» y las impresoras con control muestran «⏸ Pausado».
3. Mientras dura la pausa, todos los trabajos se liberan sin evaluar. En el Registro aparecen como permitidos con el motivo «Control pausado».
4. Pulsa **Reanudar control** para volver a evaluar.

La pausa se guarda: sigue vigente después de reiniciar la app. También se pausa y reanuda desde la bandeja (capítulo [10](10-bandeja-menu-y-atajos.md)).

### Conceder permiso en Windows

En Windows, administrar una cola puede requerir permiso sobre la impresora. Si falta, la app pregunta:

> «Windows necesita permiso para administrar esta impresora. ¿Concederlo ahora? (pedirá confirmación de administrador una vez)»

Pulsa **Conceder** y acepta el aviso de Control de cuentas de usuario. Si activaste la regla global, la pregunta lista todas las colas sin permiso: «…administrar estas impresoras: A, B…».

| Sistema | Qué hace la app al activar el control |
|---|---|
| macOS / Linux | Marca la cola CUPS para retener los trabajos (`job-hold-until-default`). |
| Windows | Pausa la cola en el spooler; requiere permiso sobre la impresora. |

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Impresoras actualizadas» | Se volvió a leer la lista de colas. |
| «Windows necesita permiso para administrar…» | Falta permiso sobre la cola; pulsa **Conceder**. |
| «⚠ Esta impresora no admite retención por cola» | Esa cola no se puede controlar. |
