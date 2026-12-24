# Perfil del proyecto — Código Germinación

Fuente de verdad de Clarify, constitution, rutas y decisiones. Se cierra con `CG.clarify` y se completa en `CG.plan`.  
Puerta DONE: `docs/RECETA_MENOS_REWORK.md` §Puerta DONE. Fases: `docs/WORKFLOW.md`.

**Proyecto:** Clínica veterinaria · **Fecha:** 2026-12-09 · **Responsable de negocio:** Álvaro (cliente del temario) · **Quien construye:** Nayib (estudiante)

**Siguiente acción:** la app en `app/` (spec `docs/specs/ESPECIFICACION_CLINICA.md`). Ninguna tarea está en `DOING` ni en `DONE`. T03 sigue esperando el proyecto Supabase.

## A) Clarify (`CG.clarify`)

Sin esta tabla cerrada no hay Plan. En **ritmo demo** el mínimo es **C1–C6 + C10–C15** (`docs/MODO_DEMO.md`): dispositivo, remoto/CI y canal de distribución nunca se dejan en blanco. Solo C7–C9 admiten `N/A` + motivo.

| # | Pregunta | Respuesta | Estado |
|---|---|---|---|
| C1 | Flujo crítico de valor (1 frase) | Buscar o crear propietario, registrar la mascota, abrir la ficha, guardar una consulta de medicina general y volver a verla al entrar. | cerrado |
| C2 | Usuario principal y roles (modos ≠ roles) | Personal de la clínica. Roles: `clinic_admin`, `veterinarian`, `receptionist`, `assistant`. No hay `super_admin`. Modo (no rol): no autenticado. El propietario y la mascota son registros, no cuentas. Una sola app. | cerrado |
| C3 | Plataforma(s): Android / iOS / Web / Windows / macOS / Linux | Android e iOS. Cliente: Flutter, una base de código. No se implementa en este plan. | cerrado |
| C4 | Datos: **D1 Firebase nube** / **D2 Supabase nube** / **D3 hosting web**. Siempre conexión directa: sin emulador ni stack local. El agente recomienda una, el dueño decide | **D2 Supabase nube** (Postgres + Auth + Storage + RLS). Dev separado de prod. Identificadores: pendiente — el dueño aún no creó el proyecto. Sin emulador ni `supabase start`. | cerrado |
| C5 | Ritmo: demo rápido / proyecto completo | Proyecto completo. | cerrado |
| C6 | “Hecho del día 1” (qué se ve funcionando) | El flujo de C1 en un teléfono físico: la consulta guardada sigue en la ficha al volver a entrar. Odontología no es el día 1. | cerrado |
| C7 | Fuera de alcance (lista corta y explícita) | Fase 2, sin código en v1: Stripe, IAP, WhatsApp, Bluetooth, portal QR del tutor, `super_admin`, peluquería, guardería, POS, IA, factura electrónica, dashboard de ingresos. Odontología **sí** entra (T10), en la misma historia; no es el día 1. País no confirmado: no se cita una ley ni el SRI. | cerrado |
| C8 | Offline: ¿qué debe funcionar sin red? (`docs/OFFLINE.md`) | `N/A` en la primera rebanada: es en línea. Si la nube no confirma el guardado, la UI no dice que la consulta quedó registrada. Escritura offline = fase posterior (T14), no día 1. | cerrado |
| C9 | Pagos: ¿hay cobro? ¿dónde ocurre? | `N/A` en v1. No hay cobro dentro de la app. | cerrado |
| C10 | Dispositivo de prueba (teléfono físico / navegador / desktop) | Teléfono físico (Android o iOS). No Chrome ni emulador como estándar. | cerrado |
| C11 | Remoto y CI: **GitHub Actions** o **GitLab CI** (marcar uno) | **GitHub Actions.** Repo: `https://github.com/nuneznayib9/cod-germinacion.git`. Rama `main`. El pipeline aún no está en verde: eso es T02. | cerrado |
| C12 | Distribución Android: Play / **APK directo** / `N/A` + motivo | **Play / tiendas:** Google Play y App Store. No APK directo. | cerrado |
| C13 | Ritmo: **proyecto completo** / demo-piloto. Si completo: carpetas de dominio y umbral de cobertura | Proyecto completo. Decisión de arranque del plan: `lib/dominio,lib/aplicacion · 90%` (el ejemplo de la plantilla). | cerrado |
| C14 | **Marca**: ¿hay logo, colores corporativos o manual de marca? ¿Dónde están los archivos? Si no hay, el agente propondrá el tema en `T-TEMA` | Sin marca — proponer en `T-TEMA`. El proyecto se llama «Clínica veterinaria». Prohibido un nombre comercial. | cerrado |
| C15 | **Contexto real de uso**: ¿exterior con sol, guantes, prisa, jornada larga, una mano? | Interior de clínica, entre pacientes, a menudo con una mano, prisa, luz artificial. No es exterior con sol ni guantes. | cerrado |

**Derivadas automáticas:**

- C12 = Play y App Store, no APK directo → auto-update de APK = `N/A` (motivo en C12). `T07` = `N/A`.
- C2 es una sola app de personal, sin par cliente+ops. C12 no es APK directo → **T-PUSH** y **T-OFFLINE** de la rebanada = `N/A` + motivo. La escritura offline posterior queda en T14, no en el día 1.
- C4 → D2 en `docs/database/CAMINO_POR_STACK.md`. Entorno de dev distinto de producción. Identificadores pendientes.
- C14/C15 entran en `T-TEMA`. Sin marca no se bloquea el plan: el tema se propone allí.
- C13 = proyecto completo → control 2b: `scripts/cobertura.ps1` con `lib/dominio,lib/aplicacion` y umbral 90 %. El job ya está previsto en `.github/workflows/ci.yml`. No se ha ejecutado. La app de `app/` guarda el dominio en `app/lib/features/**/domain`. Esta sesión no reclama ese 90 %.

## B) Constitution (6–10 reglas no negociables)

Reglas del **proyecto**, no del kit. Si una regla se rompe, se para y se decide; no se “arregla después”.

Quién puede cambiarlas: el responsable de la clínica (dueño del producto), Álvaro. Nayib no las cambia por comodidad de implementación.

| # | Regla no negociable | Por qué | Quién la puede cambiar |
|---:|---|---|---|
| 1 | Una consulta cerrada no se edita en silencio. Estados: borrador (editable), cerrada, anulada. La corrección es un addendum con usuario, fecha y hora. | Una historia clínica que cambia sin rastro no sirve. | Álvaro |
| 2 | Un propietario con historia se archiva, no se borra. | Borrar al dueño borra el contexto de la mascota. | Álvaro |
| 3 | Si la mascota cambia de propietario, se conserva la historia y queda registro del cambio. | La historia es de la mascota, no se reinicia con el traspaso. | Álvaro |
| 4 | Un usuario de una clínica no lee datos de otra. RLS por `clinica_id`. La v1 opera una clínica; el id va en el modelo desde el inicio. | El aislamiento no se deja para “cuando haya la segunda”. | Álvaro |
| 5 | Recepción no escribe diagnóstico ni historia clínica. El permiso se niega en el servidor, no solo ocultando botones. | Recepción agenda y registra; no clínica. | Álvaro |
| 6 | La próxima fecha de vacuna o desparasitación la pone el veterinario. El sistema no la calcula solo. | Un cálculo automático inventa una indicación médica. | Álvaro |
| 7 | Cada movimiento de stock (entrada, uso clínico, ajuste, pérdida, vencido) queda con usuario, fecha, motivo y cantidad. No se borra un movimiento para cuadrar. | El inventario se audita; no se maquilla. | Álvaro |
| 8 | Si la nube no confirma el guardado, la UI no lo muestra como éxito. La receta sale de una consulta; el sistema no prescribe solo. | Mentir el guardado o inventar una receta es peor que esperar. | Álvaro |

## C) Rutas de decisión

### Visual (V1–V4) — marcar una

| Ruta | Qué es | Cuándo elegirla |
|---|---|---|
| ☑ V1 | Stitch **MD-first** (`docs/stitch/PANTALLAS_PARA_STITCH.md`) | Hay UI y no hay diseño previo; se implementa desde el MD (HTML a mano solo al final). |
| ☐ V2 | Diseño externo entregado (Figma u otro) | Ya existe diseño aprobado que hay que respetar 1:1. |
| ☐ V3 | Tokens / UI estándar del framework | UI interna o de operación; prioriza velocidad sobre marca. |
| ☐ V4 | Sin UI (API, servicio, batch) | No hay pantallas; `N/A` + motivo en Fase 2V. |

En V1–V3, antes de maquetar: Actor UX (`T-UX`) → contrato de datos (`T-DATOS`, `docs/CONTRATO_DATOS.md`) → tema visual (`T-TEMA`, `docs/TEMA_VISUAL.md`) → Actor UI (`T-UI`).

`PANTALLAS_PARA_STITCH.md` no se genera en este plan. Es `T-UI`, después de `T-DATOS` y `T-TEMA`.

### Datos (D1–D3) — marcar una · siempre nube directa

| Ruta | Qué es | Cuándo elegirla |
|---|---|---|
| ☐ D1 | **Firebase en la nube** (Firestore + Auth + Storage + FCM) | Móvil primero, tiempo real, push nativo, poco backend propio. |
| ☑ D2 | **Supabase en la nube** (Postgres + RLS + Storage) | SQL relacional, reportes, RLS y migraciones versionadas. |
| ☐ D3 | **Hosting web / servidor propio** (MySQL/Postgres + API) | Ya hay servidor/ERP, o el dato no puede salir del proveedor actual. |

**Sin emulador ni stack local**: se trabaja contra un entorno de **dev en la nube** separado de producción. Offline-first no es una ruta, es una capacidad (`T-OFFLINE`).

| Campo | Valor |
|---|---|
| Recomendación del agente + motivo (una frase) | D2: la historia clínica, el inventario y los roles son relacionales y se protegen por fila. |
| Decisión del dueño | D2 aceptada. |
| Identificador del entorno **dev** | Pendiente — el dueño aún no creó el proyecto. |
| Identificador del entorno **producción** | Pendiente — el dueño aún no creó el proyecto. Separado de dev. |

Detalle y pre-flight: `docs/database/STACK_DB.md`, `docs/database/CONECTAR_BD.md`, `docs/database/CAMINO_POR_STACK.md`.

**Cliente (previsto, no creado):** Flutter. Versión de arranque del YAML del kit: Flutter `3.32.0` stable. Se confirma con `flutter --version` en T01. No se ejecutó en esta sesión.

**Auth prevista:** Supabase Auth, correo y contraseña, solo personal. Sin cuentas de propietarios.

## D) Supuestos y riesgos

| # | Supuesto | ¿Reversible? | Cómo se valida |
|---:|---|---|---|
| S1 | La v1 opera una clínica. Cada registro lleva `clinica_id` desde el modelo. No hay planes ni precios SaaS. | ☑ Sí ☐ No | Cuando exista una segunda clínica, el id ya está; no se rediseña el dato. |
| S2 | El país no está confirmado. Los datos del propietario se tratan como personales sin citar una ley. | ☑ Sí ☐ No | Álvaro confirma el país antes de añadir documento de identidad, facturación o retención legal. |
| S3 | El personal entra con correo y contraseña. No hay login social en v1. | ☑ Sí ☐ No | T05: entra y sale un usuario de prueba por rol. |
| S4 | Flutter `3.32.0` del YAML es la versión de arranque de CI y de local. | ☑ Sí ☐ No | T01: `flutter --version`. Si cambia, se cambia el YAML y `VERIFICACION.md` juntos. |
| S5 | La prueba de producto es un teléfono físico. Aún no hay modelo ni sistema anotados. | ☑ Sí ☐ No | T04 y T06, en el aparato que tenga Nayib o Álvaro. |
| S6 | Perro y gato tienen fórmulas dentales distintas. El resto de especies no tiene odontograma en v1. | ☑ Sí ☐ No | T10, contra la ficha de odontología. |

| # | Riesgo | Impacto | Mitigación | Responsable |
|---:|---|---|---|---|
| R1 | No existe proyecto Supabase. T03 no puede correr. | ☑ Alto ☐ Medio ☐ Bajo | El plan no inventa URL ni claves. T03 espera a que el dueño cree dev y prod. | Álvaro crea; Nayib no inventa el id |
| R2 | Recepción lee o escribe historia si el permiso queda solo en la UI. | ☑ Alto ☐ Medio ☐ Bajo | RLS y rol en servidor. Caso negativo en T03/T05 y en GWT-4. | Nayib implementa; Álvaro acepta la regla |
| R3 | La app muestra “consulta registrada” antes de la confirmación de la nube. | ☑ Alto ☐ Medio ☐ Bajo | Constitución 8. El día 1 no encola offline. | Nayib en T06 |
| R4 | Se asume un país y se cuela factura o una ley que no corresponde. | ☐ Alto ☑ Medio ☐ Bajo | País pendiente. Factura y WhatsApp fuera de v1. | Álvaro |

Riesgos de seguridad: `docs/SEGURIDAD.md`. Deuda del molde: `docs/DEUDA_CODIGO_GERMINACION.md`.

## E) Decisiones cerradas

Una fila por decisión cerrada. Las costosas o difíciles de revertir necesitan ADR. El texto del ADR está en `docs/EXPEDIENTE_TECNICO.md` §8.

| Fecha | Decisión | Alternativa descartada | Motivo | ¿ADR? |
|---|---|---|---|---|
| 2026-12-09 | Proyecto «Clínica veterinaria», sin marca | Un nombre comercial | El dueño no dio marca. El tema se propone en T-TEMA. | ☐ |
| 2026-12-09 | App de personal. Propietario y mascota son registros | Cuentas para el dueño de la mascota | No hay portal del dueño en v1. | ☐ |
| 2026-12-09 | Flutter, Android e iOS, una base | Dos apps nativas o solo web | Un código para las dos tiendas. | ☑ |
| 2026-12-09 | D2 Supabase nube, dev ≠ prod | D1 Firebase; emulador local | Relacional por historia, inventario y roles. | ☑ |
| 2026-12-09 | Proyecto completo, cobertura 90 % en `lib/dominio,lib/aplicacion` | Demo | El ritmo pedido es completo. El umbral es el ejemplo de la plantilla, como decisión de arranque. | ☐ |
| 2026-12-09 | Play Store y App Store | APK directo y auto-update | C12 = tiendas. T07 = N/A. | ☑ |
| 2026-12-09 | GitHub Actions en el remoto ya existente | GitLab CI | El remoto del git es GitHub. | ☐ |
| 2026-12-09 | V1 Stitch MD-first | Figma o tokens sueltos | No hay diseño previo. El MD de pantallas espera a T-UI. | ☐ |
| 2026-12-09 | Primera rebanada en línea. Offline de escritura después | Offline el día 1 | Si la nube no confirma, no hay éxito. | ☐ |
| 2026-12-09 | Pagos N/A en v1. También fuera: suscripción de tiendas, Bluetooth, factura, WhatsApp, portal del dueño | Meter cobro o mensajería en el día 1 | No están en la primera entrega. El país no está confirmado. | ☐ |
| 2026-12-09 | Tres roles fijos. Permiso en servidor | Ocultar botones | Recepción no clínica; veterinario no administra usuarios ni precios de compra; administrador no es contabilidad. | ☐ |
| 2026-12-09 | `clinica_id` en cada registro; v1 = una clínica | Multi-empresa con planes | Aísla datos sin construir SaaS. | ☐ |
| 2026-12-09 | Odontología después de que la consulta general funcione, dentro de la misma historia | Expediente dental paralelo | Mismo hilo clínico; no es el hecho del día 1. Sigue en alcance (T10). | ☐ |
| 2026-12-09 | App de prueba en `app/` con datos en el dispositivo hasta que exista Supabase | Inventar URL o `service_role` | La spec mejorada está en `docs/specs/ESPECIFICACION_CLINICA.md`. El nombre visible es «Clínica veterinaria». | ☐ |

## F) Estado del perfil

- [x] Clarify cerrado (C1–C15; en demo, mínimo C1–C6 + C10–C15 y C7–C9 con `N/A` + motivo).
- [x] Constitution con 6–10 reglas.
- [x] Ruta visual V1–V4 y ruta de datos D1–D3 marcadas (con recomendación del agente y decisión del dueño anotadas).
- [x] Supuestos y riesgos numerados.
- [x] Decisiones cerradas con fecha.
- [x] `docs/TASKS.md` refleja dispositivo de prueba y remoto CI de este perfil.

Siguiente acción humana: usar la app en `app/` como trabajo real. No hay tarea en `DOING`. Nada de esta sesión está `DONE`.
