# 2. Configuración de inicio (asistente)

Video de este capítulo:

https://github.com/user-attachments/assets/7aea1e99-d67d-4343-8bfc-a80a2f32fe02

## Qué ves

La primera vez que abres la app aparece el diálogo «Configuración de inicio». Tiene 7 pasos y muestra el estado real de cada ajuste. Arriba dice «Paso N de 7» y una fila de puntos marca en qué paso vas.

Cada paso tiene una etiqueta de estado:

| Etiqueta | Significado |
|---|---|
| «✓ Listo» | El ajuste ya está hecho. |
| «Pendiente» | Falta hacerlo y es recomendable. |
| «Opcional» | Puedes saltarlo. |
| «Manual» | La app no puede comprobarlo: hazlo tú. |

Botones del pie:

- **Omitir configuración**: cierra el asistente.
- **Atrás**: vuelve al paso anterior (desde el paso 2).
- **Siguiente**: avanza. En el último paso dice **Terminar**.

Al cerrarlo, de cualquiera de las dos formas, no vuelve a abrirse solo. Para verlo otra vez pulsa **Asistente** en la barra lateral.

## Los 7 pasos

### Paso 1. Permiso de administrador

![Paso 1 del asistente](img/asistente-1.png)

- macOS y Linux: «Activa la protección previa a la impresión: la app ve cada trabajo antes de que salga papel (Word y otras apps lo envían sin retención). Pide la contraseña de administrador una vez.»
- Windows: «Activa la protección previa a la impresión: cada trabajo espera el veredicto de la app dentro del spooler antes de salir hacia la impresora. Pide el permiso de administrador (UAC) una vez.»
- Botón **Activar protección**, visible mientras falten colas por proteger. Al terminar aparece el aviso «Protección activada» y la etiqueta pasa a «✓ Listo».
- Antes de este paso conviene activar el control en al menos una impresora (capítulo [3](03-impresoras.md)). En macOS y Linux, si no hay ninguna, la app responde «No hay colas con control activo: activa el control en una impresora antes de instalar la protección».

**Por qué hace falta.** SpoolGuard retiene la cola y evalúa cada trabajo antes de liberarlo, pero hay huecos:

- macOS y Linux: algunas apps, como Microsoft Word, envían el trabajo pidiendo que no se retenga. Ese trabajo puede llegar a la impresora antes de que la app lo evalúe.
- Windows: para liberar un trabajo hay que reanudar la cola entera, así que durante un instante otro trabajo podría salir; y un trabajo que ya se está imprimiendo no se alcanza a detener.

La protección previa cierra ese hueco: cada trabajo espera el veredicto de SpoolGuard dentro del sistema de impresión, antes de enviar datos a la impresora. Si la app lo bloquea, el trabajo termina sin imprimir. Si la app no responde en 10 segundos (cerrada o con error), el trabajo se imprime, para no parar la oficina; ese plazo y el modo estricto se cambian en **Ajustes** (capítulo [7](07-ajustes-y-copias.md)).

**Qué colas protege:**

| Sistema | Pieza que se instala | Colas protegidas | Permiso |
|---|---|---|---|
| macOS | Filtro de CUPS | Las que tienen control activo y usan un controlador (PPD). Las colas sin PPD (por ejemplo, colas «raw» creadas a mano) se omiten y quedan solo con la retención de cola. | Contraseña de administrador en un diálogo del sistema. |
| Linux | Filtro de CUPS | Igual que en macOS. | Contraseña de administrador con `pkexec`. |
| Windows | Procesador de impresión `spoolguardpp` en el spooler | Las colas locales que usan el procesador estándar de Windows. Se omiten el fax, las colas con procesador de otro fabricante, las impresoras compartidas desde otro servidor y las colas con controlador V4 (por ejemplo, «Microsoft Print To PDF»), en las que Windows no usa el procesador. | Confirmación de administrador (UAC). La primera vez no hace falta reiniciar el servicio Spooler. |

Si agregas una impresora o activas el control en otra después, vuelve a activar la protección desde **Ajustes** para incluirla (capítulo [7](07-ajustes-y-copias.md)).

La protección previa no cubre la impresión directa a la IP de la impresora (capítulo [6](06-inventario-y-red.md#impresión-directa)).

### Paso 2. Notificaciones

![Paso 2 del asistente](img/asistente-2.png)

«Para ver los bloqueos al instante: Ajustes del Sistema → Notificaciones → SpoolGuard → Permitir. La app no puede comprobarlo.» Etiqueta «Manual».

| Sistema | Dónde se permiten las notificaciones |
|---|---|
| macOS | Ajustes del Sistema → Notificaciones → SpoolGuard → Permitir (es la ruta que muestra el asistente). |
| Windows | Configuración → Sistema → Notificaciones → SpoolGuard. El asistente muestra igual la ruta de macOS. |
| Linux | Depende del escritorio (GNOME: Configuración → Notificaciones). El asistente muestra igual la ruta de macOS. |

### Paso 3. Iniciar con el sistema

![Paso 3 del asistente](img/asistente-3.png)

«El control queda activo desde que se enciende el equipo.» Si está apagado aparece el botón **Activar**. La app arranca oculta en la bandeja.

### Paso 4. Reglas globales

![Paso 4 del asistente](img/asistente-4.png)

«Define qué aplicaciones, sitios o equipos se bloquean en todas las impresoras. Puedes hacerlo ahora o después.» El botón **Abrir Reglas** cierra el asistente y abre la vista Reglas (capítulo [4](04-reglas.md)). Queda «✓ Listo» cuando la regla global está activa y tiene al menos una entrada.

### Paso 5. Extensión de navegador (opcional)

![Paso 5 del asistente](img/asistente-5.png)

«Controla la impresión desde sitios web. Chrome pide cargarla una vez en chrome://extensions.» El botón **Instalar…** abre el diálogo «Instalar en navegador» (capítulo [8](08-extension-navegador.md)). Queda «✓ Listo» si la extensión se comunicó con la app en los últimos 3 minutos.

### Paso 6. Contraseña de la app (opcional)

![Paso 6 del asistente](img/asistente-6.png)

«Evita que otras personas cambien las reglas.» El botón **Definir en Ajustes** cierra el asistente y abre Ajustes (capítulo [7](07-ajustes-y-copias.md)).

### Paso 7. Probar

![Paso 7 del asistente](img/asistente-7.png)

«Imprime desde una app bloqueada: debe verse «bloqueado» en Registro y no salir papel. Luego imprime desde una permitida.» Pulsa **Terminar**.

## Cómo se hace

1. Abre la app por primera vez (o pulsa **Asistente** en la barra lateral).
2. En el paso 1, pulsa **Activar protección** y escribe la contraseña de administrador del equipo en el diálogo del sistema.
3. Pulsa **Siguiente** y permite las notificaciones en el sistema.
4. En el paso 3, pulsa **Activar** para que SpoolGuard arranque con el equipo.
5. En el paso 4, pulsa **Abrir Reglas** si quieres crear la regla global ahora. Para seguir con el asistente, vuelve a abrirlo desde **Asistente**.
6. Pasos 5 y 6: opcionales.
7. En el paso 7, haz una prueba real de impresión y revisa el Registro. Pulsa **Terminar**.

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Protección activada» | Se instaló la protección previa en las colas con control activo. |
| «No hay colas con control activo: activa el control en una impresora antes de instalar la protección» | macOS y Linux. Activa primero el interruptor de una impresora o la regla global. |
| «No se concedió el permiso (¿se canceló la confirmación de administrador?)» | Windows. Se canceló el UAC o no hubo permiso. Vuelve a pulsar **Activar protección** y acepta. |
| «Falta winguard.dll junto a la aplicación: reinstala SpoolGuard» | Windows. Falta el componente de la protección en la carpeta de la app. Reinstala con el `.msi`. |
| «No aplica en este sistema.» | El paso 1 no aplica en esta plataforma; queda «✓ Listo». |
