# Tareas atómicas — Código Germinación

> Backlog ejecutable tras **Plan**. Una sola `DOING`. Demo: **T01–T07** (+ **T-UX**, **T-DATOS**, **T-TEMA**, **T-UI**, + **T-PUSH** / **T-OFFLINE** si dual-app o APK).  
> Orden canónico, **puerta DONE** y límites de tamaño: `docs/RECETA_MENOS_REWORK.md`. Ritmo demo: `docs/MODO_DEMO.md`.  
> Producto/UI: `docs/ACTOR_UX_UI.md`, regla `20-actor-ux-ui` (ninguna pantalla sin ficha UI).  
> Datos: `docs/CONTRATO_DATOS.md`, regla `21-contrato-de-datos` (ninguna pantalla sin contrato).  
> Push + offline: `docs/specs/MODULO_NOTIFICACIONES_PUSH.md`, `docs/OFFLINE.md`, regla `18-push-offline`.

**Proyecto:** Clínica veterinaria  
**Flujo crítico:** Buscar o crear propietario → registrar mascota → abrir ficha → guardar consulta de medicina general → seguir viéndola al volver a entrar.  
**Dispositivo de prueba:** teléfono físico (Android o iOS). No emulador como estándar.  
**Remoto CI:** GitHub Actions — `https://github.com/nuneznayib9/cod-germinacion.git`, rama `main`  
**Tarea actual:** ninguna en `DOING`  
**Siguiente acción:** el trabajo real es la app en `app/` (spec `docs/specs/ESPECIFICACION_CLINICA.md`). No está `DONE`: no hay PASS en REGISTRO. T03 (Supabase) sigue bloqueada. T10 odontología sigue en alcance. En la app ya están el control de cuidado, la ficha para el tutor y las páginas ilustradas; eso no cierra ninguna puerta. Pagos, WhatsApp, Bluetooth, portal QR, `super_admin`, peluquería, guardería, POS, IA, factura y dashboard de ingresos siguen fuera de v1.

`listo-doc` = el documento de producto está escrito. **No es `DONE`:** no hay fila PASS en `docs/evidencias/REGISTRO.md`. No se ejecutó `registro.ps1` en el plan.

## Estados

| Estado | Significado |
|---|---|
| `TODO` | Pendiente |
| `DOING` | En curso (solo una) |
| `DONE` | Puerta DONE + **fila PASS en REGISTRO** (sin REGISTRO no hay DONE) |
| `N/A` | No aplica (**motivo obligatorio**; p. ej. web-only sin APK / sin par cliente+ops) |
| `listo-doc` | Documento cerrado en el plan. No cuenta como DONE |

## Backlog (orden fijo de rebanada)

Una fila = **una** cosa comprobable que cabe en una sesión. Si no cabe, se parte en dos filas (límites: `RECETA_MENOS_REWORK.md` §Tamaño del trabajo).

El contrato de identidad no sustituye a T03. T03 sigue siendo seed y RLS en la nube. El documento de clínica + usuario es **T-DATOS-ID**, después de auth y antes del contrato del flujo, que es el sitio del orden canónico para papeles de datos.

| ID | Módulo | Tarea (1 acción) | Depende | DoD verificable | Estado | Evidencia |
|---|---|---|---|---|---|---|
| T-UX | Producto | Actor UX: roles, modo no autenticado, flujo del día 1, síntesis (`ACTOR_UX_UI.md` §§A–D y borrador §F) | Specify + Challenge | Inventario + ficha por rol/modo + síntesis. Sin fichas de pantalla. | listo-doc | `ACTOR_UX_UI.md` 2026-12-09. Sin PASS |
| T01 | Scaffold | Crear el proyecto Flutter «Clínica veterinaria» (Android e iOS), carpetas `lib/dominio`, `lib/aplicacion`, `lib/datos`, `lib/presentacion`, sin pantallas de negocio | Plan | `flutter analyze` exit 0 en local. La app abre en blanco o con un arranque vacío, sin flujo clínico | TODO | 2026-12-09 hay código en `app/` (`lib/core`, `lib/features`), con flujo de prueba en memoria. No es esta puerta: sin PASS |
| T02 | CI | Dejar `.github/workflows/ci.yml` igual a `docs/VERIFICACION.md`: format, analyze, test, cobertura 90 %, build APK arm64 solo en `main` | T01 | Pipeline verde en GitHub Actions (URL en REGISTRO). El APK de CI no es el canal de distribución | TODO | |
| T03 | Datos | Pre-flight D2 + migraciones + RLS + seed sintético en el **proyecto Supabase de dev** | T01 | Dev distinto de prod, con identificadores reales. Seed de los tres roles. Caso + y caso − (recepción no escribe diagnóstico; otra `clinica_id` no se lee). Sin emulador | TODO | Bloqueada hasta que el dueño cree el proyecto. No inventar URL |
| T04 | Smoke | Una escritura de prueba desde el teléfono físico contra dev | T03 | La fila se ve en el dashboard de Supabase. No es el flujo clínico completo | TODO | |
| T05 | Auth | Login de personal (correo y contraseña) y test de núcleo de sesión/rol | T03 | Entra y sale. El rol sale del servidor. `flutter test` del núcleo auth en verde | TODO | |
| T-DATOS-ID | Datos | Contrato mínimo de identidad: `clinica` + `usuario` (documento, no código) | T05 | `CONTRATO_DATOS.md` con esas dos entidades: campos, rol en servidor, `clinica_id`, un caso negativo. Checklist de esas entidades. Sin pantallas | TODO | |
| T-DATOS | Datos | Contrato del flujo crítico: propietario, mascota, consulta, addendum | T-DATOS-ID | DoD de la plantilla: campos, estados con copy, permisos con caso negativo (GWT-4), repo y proveedor, offline `N/A` + motivo del día 1. §G de esas entidades | TODO | |
| T-TEMA | Producto/UI | Tema: C14 sin marca (proponer) y C15 interior, una mano, prisa, luz artificial. Ficha + galería | T-DATOS | Ficha sin pendientes y galería aprobada en el teléfono. Sin esto no se maqueta | TODO | |
| T-UI | Producto/UI | Ficha UI por pantalla del flujo de día 1 + `puedeAbrir` por pantalla + MD Stitch | T-TEMA | Una ficha con `Cómo se llega` por pantalla del flujo UX. Matriz de pantallas. `PANTALLAS_PARA_STITCH.md` en este momento, no antes | TODO | |
| T06 | Rebanada | Flujo crítico en el teléfono: propietario → mascota → consulta general → visible al volver | T05, T-UI | GWT-1 a GWT-5 en el dispositivo. Pantalla 1:1 con su ficha y con el contrato. Recepción no guarda diagnóstico | TODO | |
| T-PUSH | Push | Aviso bidireccional | T06 | — | N/A | Una sola app de personal. No hay par cliente+ops. C12 no es APK directo |
| T-OFFLINE | Offline | Humo de escritura sin red en la rebanada | T06 | — | N/A | El día 1 es en línea. Si la nube no confirma, no hay éxito. La fase posterior es T14 |
| T07 | Auto-update | Publicar APK y detectar update | T06 | — | N/A | Play Store y App Store. No hay APK directo |
| T08 | Agenda | Citas: crear y ver la del día | T06 | Recepción crea una cita y sigue ahí al volver a entrar. El veterinario la ve. Sin diagnóstico en esa pantalla | TODO | |
| T09 | Vacunas | Vacuna y desparasitación con fecha puesta por el veterinario | T06 | RN6: no hay fecha calculada sola. Recepción no la escribe. Queda en la misma ficha | TODO | |
| T10 | Odontología | Tipo de consulta odontología en la misma historia: odontograma perro/gato, hallazgo por pieza, procedimiento | T06 | No es expediente paralelo. Fórmulas distintas. Hallazgos: sarro, gingivitis, fractura, ausencia, movilidad. Procedimiento (limpieza, extracción) con veterinario, fecha y notas | TODO | Sigue en alcance. La app de prueba ya tiene dominio y pantalla; la puerta de esta fila no está cerrada |
| T11 | Receta | PDF de receta salido de una consulta | T06 | RN8: sin consulta no hay receta. El sistema no propone el texto clínico. El PDF legal con QR es el paso siguiente, no esta fila cerrada | TODO | La app de prueba solo emite una línea si el veterinario confirma y hay licencia |
| T12 | Inventario | Movimientos: entrada, uso clínico, ajuste, pérdida, vencido | T06 | RN7: usuario, fecha, motivo, cantidad. No se borra un movimiento. Veterinario solo el uso ligado a consulta. Administrador ve stock y valor | TODO | |
| T13 | Clínica | Usuarios, roles y configuración de la clínica | T05 | Solo administrador. El rol nuevo no lo escribe el cliente. Sigue habiendo una clínica en v1 | TODO | |
| T14 | Offline | Fase posterior: escritura sin red, con la arquitectura del kit | T06 | No es día 1. Cuando se abra, sigue `docs/ARQUITECTURA_OFFLINE.md` y la UI no miente. Hasta entonces T-OFFLINE sigue `N/A` | TODO | |
| T-E2E | E2E | Patrol: un recorrido por rol + capturas (**último paso**) | Módulos de v1 en Converge | Dev con seed, jamás prod. Luego se quita Patrol | TODO | |
| T-MANUAL | Cierre | Manual por rol con las capturas de T-E2E | T-E2E | Un manual por rol, sin pantallas que ese rol no abre | TODO | |
| FUERA-BT | — | Bluetooth | — | — | N/A | Fuera de la primera entrega |
| FUERA-SUSC | — | Suscripción de tiendas | — | — | N/A | Fuera de la primera entrega |
| FUERA-WA | — | WhatsApp | — | — | N/A | Fuera de la primera entrega |
| FUERA-FAC | — | Factura electrónica | — | — | N/A | Fuera de la v1. País no confirmado. No se asume el SRI |
| FUERA-PORTAL | — | Portal del dueño / QR del tutor | — | — | N/A | El propietario es un registro, no una cuenta. El QR no entra en v1 |
| FUERA-STRIPE | — | Stripe | — | — | N/A | Fase 2. v1 sin cobro |
| FUERA-IAP | — | Compras en tiendas | — | — | N/A | Fase 2. Misma decisión que la suscripción |
| FUERA-SUPER | — | super_admin break-glass | — | — | N/A | Solo roles de clínica |
| FUERA-PELU | — | Peluquería | — | — | N/A | Fase 2 |
| FUERA-GUARD | — | Guardería | — | — | N/A | Fase 2 |
| FUERA-POS | — | POS | — | — | N/A | Fase 2 |
| FUERA-IA | — | IA | — | — | N/A | Fase 2 |
| FUERA-DASH | — | Dashboard de ingresos | — | — | N/A | Fase 2. No hay cobro en v1 |

Converge del día 1: T01, T02, T03, T04, T05 y T06 (seis). Las puertas T-DATOS-ID, T-DATOS, T-TEMA y T-UI van antes de T06 y no se funden con esas seis. T08–T14 son módulos posteriores: una tarea, un Converge cada uno cuando se implementen. No se abren junto con T01.

## Orden canónico

```text
T-UX Actor UX (antes de Plan) → T01 scaffold → T02 CI (format+analyze+test; build arm64 en default)
→ T03 seed/rules → T04 smoke cloud (si nube) → T05 auth + tests núcleo
→ T-DATOS-ID identidad → T-DATOS contrato del flujo → T-TEMA tema + galería → T-UI fichas + puedeAbrir
→ T06 flujo crítico → T-PUSH N/A → T-OFFLINE N/A (día 1) → T07 N/A (tiendas)
→ T08 agenda → T09 vacunas → T10 odontología → T11 receta → T12 inventario → T13 usuarios
→ T14 offline (fase posterior) → T-E2E → quitar Patrol → T-MANUAL
```

Orden completo con los pasos previos (Clarify, Specify, Challenge, Plan): `docs/RECETA_MENOS_REWORK.md` §Orden canónico.

## Puerta DONE (fail closed)

**Los controles están en `docs/RECETA_MENOS_REWORK.md` §Puerta DONE — tabla canónica, no se copia aquí.** Resumen operativo: sin fila PASS en `docs/evidencias/REGISTRO.md` no se marca `DONE`; la fila se escribe con `scripts/registro.ps1`.

Cobertura de este proyecto (C13): `lib/dominio,lib/aplicacion` al 90 %.

## Converge (cerrar módulo / rebanada)

Máx. 5 minutos y máx. 6 tareas por módulo (`RECETA_MENOS_REWORK.md` §Tamaño del trabajo). Si no cabe en 5 minutos, hay deuda: se anota, no se alarga la revisión.

- [ ] Alcance en la **nav del rol** (no huérfano) y coherente con la matriz `puedeAbrir`.
- [ ] Sin G/W/T huérfanos ni código sin fila (incl. excepciones del challenge si aplican).
- [ ] Cada pantalla 1:1 con su ficha UI; un primario; vacío/carga/error; sin jerga ops en cliente; sin demos en producción (regla `20`).
- [ ] Datos conformes al contrato; si el contrato cambió, anotado en `CONTRATO_DATOS.md` §Cambios (regla `21`).
- [ ] `.\scripts\auditar_ui.ps1` sin bloqueantes (placeholders, `onPressed` vacío, `catch` vacío, datos de ejemplo).
- [ ] Analyze + tests núcleo + CI + dispositivo OK.
- [ ] Proyecto completo: `.\scripts\cobertura.ps1` exit 0 — ninguna función de dominio del módulo sin test (control 2b). En demo: `N/A` + motivo.
- [ ] Push + offline: PASS o N/A+motivo (regla `18`). En este proyecto las dos puertas de la rebanada son `N/A` con motivo (perfil C2, C8, C12).
- [ ] **Artefacto publicado y probado en el dispositivo del dueño** (regla `19`) o `N/A` + motivo. Aquí el canal son las tiendas, no un APK publicado por `upload_apk.ps1`. La prueba de desarrollo en el teléfono se anota en T04/T06 sin fingir que ya se subió a Play.
- [ ] `CHECKLIST` + `REGISTRO` + bitácora al día.
- [ ] Error típico nuevo → ficha en `LECCIONES_APRENDIDAS.md`.

**Módulo cerrado:** _(ninguno)_ · **Fecha:** _( )_ · **Notas:** plan 2026-12-09; siguiente = T01.

## Frases `CG.*`

| Frase | Acción |
|---|---|
| `CG.clarify` | Tabla Clarify del perfil. Hecho 2026-12-09 |
| `CG.specify` | Negocio + G/W/T. Hecho 2026-12-09 |
| `CG.challenge` | Reglas en el expediente §6.1. Hecho 2026-12-09 |
| `CG.plan` | Perfil + stack + esta tabla. Hecho 2026-12-09 |
| `CG.tasks` | Solo ajustar backlog |
| `CG.implement` | Siguiente `TODO`: **T01** |
| `CG.converge` | Checklist Converge |
