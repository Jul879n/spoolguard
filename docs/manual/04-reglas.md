# 4. Reglas

Video de este capítulo:

https://github.com/user-attachments/assets/22de48b6-540a-4f79-88bc-025f881a6ac4

## Qué ves

![Regla global](img/reglas-global.png)

Arriba, el selector **Impresora** elige qué regla editas:

- «★ Todas las impresoras (global)»: la regla global, que se suma a la de cada impresora.
- El nombre de una impresora: su regla propia. Si la global está activa, debajo dice «Además aplica la regla global.».

Con la regla global elegida aparece la tarjeta **Controlar todas las impresoras** («Se suma a las reglas de cada impresora: si cualquiera bloquea, se bloquea.») con su interruptor. Al activarla se retienen todas las colas, también las impresoras que se agreguen después.

Debajo están:

- **Modo**, con dos opciones:
  - **Bloquear coincidencias**: bloquea lo que aparezca en las listas y deja pasar el resto.
  - **Permitir solo coincidencias**: solo deja pasar lo que aparezca en las listas y bloquea el resto.
- Tres listas, cada una con su campo y el botón **Agregar**:

| Lista | Qué escribir | Ejemplos |
|---|---|---|
| Aplicaciones | Nombre de la app o parte del nombre del documento. `*.ext` busca por extensión. No distingue mayúsculas. | `Microsoft Word`, `*.docx`, `Presupuesto` |
| Sitios web | Dominio. Cubre sus subdominios (`facebook.com` incluye `www.facebook.com`). | `facebook.com`, `youtube.com` |
| IP / equipos | IP exacta, rango CIDR IPv4 o nombre del equipo. | `192.168.10.21`, `192.168.10.0/24`, `PC-BODEGA` |

Sin entradas, cada lista dice «Sin entradas». Bajo Sitios web se lee: «Opcional: sin la extensión de navegador solo coincide si el título de la página incluye el dominio.» (capítulo [8](08-extension-navegador.md)).

Cada entrada es un chip con dos botones: ⏸ (**Suspender**) y ✕ (quitar).

### Sugerencias de aplicaciones

![Sugerencias al escribir una aplicación](img/reglas-sugerencias-apps.png)

Al escribir en Aplicaciones aparece una lista con hasta 8 apps instaladas en el equipo que contienen el texto. Al elegir una se agrega de inmediato.

| Sistema | De dónde salen las sugerencias |
|---|---|
| macOS | Apps `.app` de las carpetas de aplicaciones. |
| Windows | Accesos directos del menú Inicio (sin desinstaladores ni ayudas). |
| Linux | Lanzadores `.desktop` instalados. |

### Cómo se combinan las reglas

Para cada trabajo, la app revisa en este orden: aplicaciones, sitios e IP. La primera coincidencia es el motivo.

| Regla global | Regla propia | Resultado |
|---|---|---|
| Apagada | Apagada | Se imprime sin evaluar. |
| Apagada | Activa | Decide la regla propia. |
| Activa | Apagada | Decide la global; el motivo empieza con «Global · ». |
| Activa | Activa | Si la global bloquea, se bloquea (motivo «Global · …»). Si no, decide la propia. |

El bloqueo gana siempre.

### Motivos en el Registro

| Motivo | Cuándo aparece |
|---|---|
| «Aplicación: X» | Coincidió la entrada X de Aplicaciones. |
| «Sitio: X» | Coincidió la entrada X de Sitios web. |
| «IP: X» | Coincidió la entrada X de IP / equipos. |
| «Sin coincidencia» | Modo bloquear y nada coincidió: se permite. |
| «No está en la lista permitida» | Modo permitir y nada coincidió: se bloquea. |
| «Global · …» | Lo decidió la regla global. |
| «Datos insuficientes» | El trabajo llegó sin nombre de documento. Se permite o bloquea según Ajustes (capítulo [7](07-ajustes-y-copias.md)). |
| «Control pausado» | El control estaba en pausa: se liberó sin evaluar. |

## Cómo se hace

### Bloquear Word en una impresora

1. Ve a **Reglas** y elige `Contabilidad` en **Impresora**.
2. Comprueba que el modo sea **Bloquear coincidencias**.
3. En Aplicaciones escribe `Word` y elige «Microsoft Word» en la lista.
4. Si la impresora no tenía control propio, actívalo en **Impresoras** (capítulo [3](03-impresoras.md)).
5. Imprime un documento de Word: en el Registro aparece «✕ Bloqueado» con «Aplicación: Microsoft Word».

En macOS, CUPS no informa la aplicación de origen: solo el nombre del documento. Por eso conviene agregar también la extensión, por ejemplo `*.docx`.

### Permitir solo Excel en una impresora

1. Elige la impresora en **Impresora**.
2. Pulsa **Permitir solo coincidencias**.
3. En Aplicaciones agrega «Microsoft Excel» y `*.xlsx`.
4. Todo lo que no coincida queda bloqueado con el motivo «No está en la lista permitida».

### Bloquear un equipo en todas las impresoras

1. Elige «★ Todas las impresoras (global)».
2. Activa **Controlar todas las impresoras**.
3. En IP / equipos escribe `192.168.10.21` y pulsa **Agregar**.
4. Los trabajos que lleguen desde ese equipo se bloquean con «Global · IP: 192.168.10.21».

Para bloquear una subred completa usa un rango: `192.168.10.0/24`.

### Suspender una regla por 1 hora

![Diálogo para suspender una regla](img/reglas-suspender.png)

1. En el chip de la regla, pulsa ⏸.
2. Se abre «Suspender «X»»: «La regla deja de aplicar y vuelve sola al terminar el plazo.».
3. Elige un plazo: **15 minutos**, **1 hora**, **4 horas**, **Hasta mañana 08:00** o **Hasta reanudar a mano**.
4. El chip queda atenuado y muestra hasta cuándo («hasta vie. 15:30», por ejemplo) o «hasta reanudar».
5. Para reactivarla antes, pulsa ▶ (**Reanudar**) en el chip.

Las reglas suspendidas no cuentan en «Propias · N» ni en «Global · N».

### Quitar una regla

Pulsa ✕ en su chip. Se borra de inmediato.

### Regla propia de una impresora

![Regla propia de una impresora](img/reglas-impresora.png)

1. Elige la impresora en **Impresora**.
2. Agrega entradas en las listas. La primera entrada fija el modo **Bloquear coincidencias** si no habías elegido otro.
3. Activa el interruptor de la impresora en **Impresoras** si aún no lo está.

## Mensajes que puedes ver

| Mensaje | Qué significa |
|---|---|
| «Además aplica la regla global.» | Estás editando una impresora y la global está activa. |
| «Windows necesita permiso para administrar…» | Ver capítulo [3](03-impresoras.md). |
