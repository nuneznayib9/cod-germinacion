# Expediente técnico — Código Germinación

Documento único del proyecto. Se abre en `CG.specify` y se cierra en Fase 7 (`docs/WORKFLOW.md`).  
Puerta DONE: `docs/RECETA_MENOS_REWORK.md` §Puerta DONE.

**Proyecto:** Clínica veterinaria · **Ritmo:** ☐ demo rápido ☑ proyecto completo · **Fecha:** 2026-12-09

Responsable de negocio: Álvaro (cliente del temario). Quien construye: Nayib (estudiante). Sin correos ni teléfonos en este documento.

Este expediente está en nivel de plan. No describe software construido. La casilla «refleja lo construido» queda abierta hasta el cierre.

## Alcance según ritmo

| Ritmo | Qué se rellena | Specs sueltos |
|---|---|---|
| Demo rápido | **§§1–8** (breves). **§§9–16 = `N/A` + motivo** en una línea (ver `docs/MODO_DEMO.md`). §§17–20 no aplican. | No exigidos: los G/W/T viven aquí. |
| Proyecto completo | **§§1–20** completas. | `docs/specs/` por módulo, obligatorios. |

`N/A` sin motivo escrito no vale en ninguna sección.

## 1. Problema y resultado de negocio

La clínica de medicina general, con un área de odontología veterinaria, necesita que el personal deje la consulta en una ficha que siga ahí al día siguiente. Hoy el plan no asume un sistema previo: el dolor es no poder buscar al propietario, registrar la mascota y guardar la consulta en el teléfono de quien atiende.

Resultado observable del día 1: un veterinario completa el flujo crítico en un teléfono físico y, al volver a entrar, la consulta sigue en la ficha. Si la nube no confirmó el guardado, la pantalla no dice que quedó registrada.

Señal de éxito de la v1, más adelante: recepción no puede guardar un diagnóstico (probado en servidor), y la odontología cuelga de la misma historia, no de un expediente paralelo.

## 2. Usuarios y roles

Una sola app móvil. La usan personas de la clínica. Inventario: `docs/ACTOR_UX_UI.md` §B.

| Quién | Qué es |
|---|---|
| Recepción | Rol. Propietarios, mascotas, citas. No historia, no diagnóstico, no vacunas, no recetas, no inventario, no usuarios. |
| Veterinario | Rol. Lo de recepción, más historia, consultas, diagnóstico, vacunas, desparasitación, odontología y recetas. En inventario, solo consumo ligado a una consulta cuando ese módulo exista. No administra usuarios ni precios de compra. |
| Administrador | Rol. Lo anterior, más usuarios, roles, configuración de la clínica e inventario completo (stock y valor). No es contabilidad. |
| No autenticado | Modo, no rol. Solo la pantalla de acceso. |
| Propietario de la mascota | Registro. No tiene cuenta. |
| Mascota | Registro. No tiene cuenta. |

## 3. Alcance incluido / excluido

**Entra en la v1, en este orden:** identidad de clínica y usuario; flujo crítico (propietario, mascota, consulta de medicina general); agenda; vacunas y desparasitación; odontología dentro de la misma historia; receta en PDF desde una consulta; inventario de movimientos; usuarios y configuración de la clínica.

**Hecho del día 1:** solo el flujo crítico. Odontología entra cuando esa consulta general ya funciona.

**No entra en la primera entrega:** portal del dueño; suscripción de tiendas; Bluetooth; factura electrónica; WhatsApp; pagos; contabilidad; planes o precios SaaS; auto-update por APK. El país no está confirmado: no se cita una ley ni se asume el SRI.

**Multi-clínica:** cada registro lleva `clinica_id`. La v1 opera una clínica.

## 4. Flujo crítico

Camino que se prueba en el teléfono del perfil:

1. El personal inicia sesión (recepción o veterinario).
2. Busca un propietario o lo crea.
3. Registra la mascota: especie, raza, edad o nacimiento, peso, foto.
4. Abre la ficha.
5. Crea una consulta de medicina general: motivo, anamnesis, diagnóstico, tratamiento.
6. Guarda. La UI solo confirma si la nube confirmó.
7. Sale y vuelve a entrar. La consulta sigue visible.

Odontología no está en estos pasos. Es un tipo de consulta posterior, en la misma historia.

## 5. Given / When / Then

Ocho escenarios del flujo y de las reglas que lo tocan. RN6, RN7 y RN8 viven en la spec de su módulo: no son el hecho del día 1.

**GWT-1 — buscar o crear propietario.**  
Dado un usuario de recepción o veterinario en la clínica, cuando busca un propietario y no existe y lo crea con los datos mínimos, entonces el propietario queda ligado a `clinica_id` y se puede volver a encontrar.

**GWT-2 — mascota incompleta.**  
Dado un propietario de la clínica, cuando se intenta registrar una mascota sin especie, entonces no se guarda y se dice qué falta. Con especie, raza, edad o nacimiento, peso y foto, la mascota queda en la ficha de ese propietario.

**GWT-3 — consulta visible al volver.**  
Dado un veterinario y una mascota de su clínica, cuando abre la ficha, registra motivo, anamnesis, diagnóstico y tratamiento, y la nube confirma el guardado, entonces al salir y volver a entrar la consulta sigue en la ficha.

**GWT-4 — no puede: recepción y diagnóstico.**  
Dado un usuario de recepción, cuando intenta guardar un diagnóstico o escribir la historia, entonces el servidor lo niega. Ocultar el botón no basta.

**GWT-5 — guardado no confirmado.**  
Dado un veterinario con la consulta lista, cuando el guardado no recibe confirmación de la nube, entonces la UI no dice que la consulta quedó registrada.

**GWT-6 — consulta cerrada.**  
Dado una consulta en estado cerrada, cuando alguien intenta cambiar motivo, anamnesis, diagnóstico o tratamiento en silencio, entonces el servidor no sustituye el original. La corrección es un addendum con usuario, fecha y hora. Borrador sí se edita. Anulada no vuelve a borrador por edición directa.

**GWT-7 — archivar, no borrar.**  
Dado un propietario que ya tiene historia, cuando el personal lo da de baja, entonces pasa a archivado y la historia sigue. No hay borrado físico.

**GWT-8 — otra clínica y cambio de propietario.**  
Dado un usuario de la clínica A, cuando pide datos de la clínica B, entonces RLS no se los da. Dado una mascota que cambia de propietario dentro de la misma clínica, entonces la historia anterior sigue y queda el registro del cambio (usuario, fecha, propietario anterior y nuevo).

`smoke` de acceso: sin sesión no hay ficha, propietarios ni consultas. Con sesión, el rol sale del servidor.

## 6. Reglas de negocio

Dueño de las reglas: la clínica, por su responsable de producto (Álvaro).

| # | Regla |
|---:|---|
| RN1 | Consulta: borrador (editable), cerrada, anulada. Cerrada no se edita en silencio. Corrección = addendum con usuario, fecha y hora. |
| RN2 | Propietario con historia se archiva, no se borra. |
| RN3 | Cambio de propietario: se conserva la historia y queda registro del cambio. |
| RN4 | Un usuario no lee datos de otra clínica. RLS por `clinica_id`. |
| RN5 | Recepción no escribe diagnóstico ni historia. |
| RN6 | La próxima fecha de vacuna o desparasitación la pone el veterinario. El sistema no la calcula. |
| RN7 | Cada movimiento de stock queda con usuario, fecha, motivo y cantidad. No se borra un movimiento para cuadrar. |
| RN8 | La receta sale de una consulta. El sistema no prescribe solo. |
| RN9 | Guardado no confirmado por la nube no se muestra como éxito. |

RN1–RN5 y RN9 obligan al día 1. RN6–RN8 obligan cuando exista su módulo.

### 6.1 Excepciones del challenge

Salida de `CG.challenge` (2026-12-09). Tabla copiada de `docs/ANALISIS_REGLAS_NEGOCIO.md` §F.

| Regla | ¿Confirmada o excepción? | Quién decide | Efecto en G/W/T | Efecto en permisos |
|---|---|---|---|---|
| RN1 Consulta cerrada no se edita en silencio. Corrección = addendum. | Confirmada | Álvaro | GWT-6 | Veterinario y administrador editan solo borrador. Recepción no escribe la consulta. Anular no es borrar. |
| RN2 Propietario con historia se archiva, no se borra. | Confirmada | Álvaro | GWT-7 | Recepción, veterinario y administrador archivan. Nadie borra el registro. El modo no autenticado no ve propietarios. |
| RN3 Cambio de propietario conserva la historia y deja registro. | Confirmada | Álvaro | GWT-8 | Quien ya puede editar la mascota registra el cambio. No se abre una historia nueva. |
| RN4 RLS por `clinica_id`. | Confirmada | Álvaro | GWT-8 | Todas las tablas del modelo. El rol no se autoasigna desde el cliente. |
| RN5 Recepción no escribe diagnóstico ni historia. | Confirmada | Álvaro | GWT-4 | Recepción: propietarios, mascotas, citas. Historia, diagnóstico, vacunas, recetas, inventario y usuarios ocultos y negados en servidor. |
| RN6 La fecha de vacuna o desparasitación la pone el veterinario. | Confirmada | Álvaro | Spec `MODULO_VACUNAS_DESPARASITACION` (no es día 1) | Recepción no escribe esas fechas. No hay job que las calcule. |
| RN7 El movimiento de stock no se borra para cuadrar. | Confirmada | Álvaro | Spec `MODULO_INVENTARIO` | Veterinario: solo uso clínico ligado a una consulta. Administrador: stock y valor. Recepción: oculto. |
| RN8 La receta sale de una consulta; el sistema no prescribe. | Confirmada | Álvaro | Spec `MODULO_RECETA` | Solo veterinario y administrador, y solo desde una consulta. |
| RN9 Sin confirmación de la nube no hay éxito. | Confirmada | Álvaro | GWT-5 | Toda escritura del día 1. No hay cola offline en la primera rebanada. |

No hay excepciones abiertas. No hay preguntas que bloqueen el plan. Los identificadores de Supabase y el país quedan pendientes y no cambian estas reglas.

## 7. Modelo de datos y contrato

Bosquejo para no contradecir el contrato. Los tipos, la obligatoriedad y el checklist §G de `docs/CONTRATO_DATOS.md` se cierran en **T-DATOS-ID** y **T-DATOS**. Este apartado no los sustituye.

| Entidad | Para qué | Notas ya cerradas |
|---|---|---|
| `clinica` | La clínica que opera la v1 | Una fila en v1. |
| `usuario` | Personal con cuenta | Rol en servidor: recepcion, veterinario, administrador. |
| `propietario` | Dueño de la mascota, sin cuenta | Estados: activo, archivado. Datos personales. |
| `mascota` | Paciente | Especie, raza, edad o nacimiento, peso, foto. `propietario_id`. |
| `consulta` | Medicina general el día 1; luego también odontología | Motivo, anamnesis, diagnóstico, tratamiento. Estados: borrador, cerrada, anulada. |
| `addendum` | Corrección de una consulta cerrada | Usuario, fecha y hora. No pisa el original. |
| `cambio_propietario` | Traspaso | Historia intacta. Usuario, fecha, anterior y nuevo. |

Cada fila lleva `clinica_id`.

Después, sin diseñarlas aquí: cita, vacuna, desparasitación, odontograma (perro y gato, fórmulas distintas), hallazgo por pieza, procedimiento dental, receta, movimiento de stock.

Foto de la mascota: Storage de Supabase, en el flujo del día 1. Reglas de acceso en T03, no en este texto.

## 8. Arquitectura y stack

**ADR — stack, datos y tiendas (2026-12-09).**  
Decisión costosa. Dueño: Álvaro. Quien la escribe: Nayib.

- Cliente Flutter, una base, Android e iOS. Se descartan dos códigos nativos.
- Datos D2 Supabase en la nube (Postgres, Auth, Storage, RLS). Se descarta Firebase: la historia, el inventario y los roles se cruzan por relaciones y se protegen por fila. Se descarta servidor propio: no hay ERP que lo imponga.
- Dev y prod son proyectos distintos. Identificadores pendientes. Sin emulador y sin `supabase start`.
- Distribución por App Store y Play Store. Se descarta APK directo, así que no hay auto-update de APK.
- Visual V1: el MD de pantallas se escribe en T-UI. Tema sin marca, en T-TEMA.

**Capas previstas (no creadas; las crea T01):**

```text
lib/dominio/        reglas y estados (cobertura)
lib/aplicacion/     casos de uso (cobertura)
lib/datos/          Supabase, repositorios
lib/presentacion/   pantallas, después de T-UI
```

Umbral de arranque: 90 % en `lib/dominio,lib/aplicacion`.

**Auth:** correo y contraseña del personal (supuesto S3). La clave `service_role` no entra en la app.

Nada de este apartado está compilado. No hay `flutter create` en esta sesión.

## 9. Seguridad y permisos

Detalle operativo: `docs/SEGURIDAD.md`. Nada de lo de abajo está probado: no hay fila PASS.

- Login del personal con Supabase Auth. Sin invitados con datos. Sin cuentas de propietarios.
- El rol vive en el servidor. El cliente no lo cambia.
- RLS por `clinica_id`, denegado por defecto. Caso negativo mínimo: recepción no escribe diagnóstico; usuario de otra clínica no lee.
- Datos personales del propietario (nombre y contacto; documento de identidad solo si más adelante el país lo exige). Datos clínicos de la mascota y foto. Se recoge el mínimo. Seeds sintéticos, sin personas reales.
- Retención de producto: archivar, no borrar, cuando hay historia. País y plazo legal: pendientes. No se cita una ley.
- Secretos en `.env` local y en secretos de GitHub Actions. No se crea `.env` en esta sesión. `.env.example` ya está en el repo, sin valores de este producto.
- Storage: la foto no usa un nombre adivinable. Límite de tipo y tamaño: se fija en T-DATOS y se prueba en T03.

## 10. Navegación por rol y matriz `puedeAbrir`

Borrador de destinos. No es ficha de pantalla. `T-UI` (después de T-DATOS y T-TEMA) escribe §E y la matriz por pantalla. La fuente de permisos de este plan es el «No ve» de `docs/ACTOR_UX_UI.md` y el §F por módulo.

| Rol | Destinos que existen para él | No llega |
|---|---|---|
| No autenticado (modo) | Acceso | Todo lo demás |
| Recepción | Propietarios, mascotas, citas (citas = T08) | Historia, consulta clínica, vacunas, odontología, recetas, inventario, usuarios |
| Veterinario | Lo de recepción + ficha y consulta. Vacunas, odontología, receta e inventario de consumo cuando su tarea exista | Usuarios, configuración, precios de compra, valor de inventario |
| Administrador | Todo lo anterior + usuarios, roles, configuración, inventario completo | Contabilidad, factura, pagos |

Lo no permitido se oculta y, además, el servidor lo niega.

## 11. Integraciones

| Servicio | Uso | Si cae |
|---|---|---|
| Supabase Auth | Sesión del personal | No hay ficha. No se finge sesión. |
| Supabase Postgres | Datos clínicos y de inventario | No se confirma el guardado (RN9). |
| Supabase Storage | Foto de la mascota | La mascota no queda “registrada con foto” si la foto no subió. |

No hay pasarela de pago, WhatsApp, Bluetooth, factura ni portal. Cuotas y región: pendientes hasta que exista el proyecto. Identificadores dev y prod: pendientes.

## 12. Offline y sincronización

`N/A` en la primera rebanada. Motivo: el día 1 es en línea. No hay cola ni éxito diferido. Si no hay red o la nube no responde, el usuario ve el fallo y puede reintentar. No ve “consulta registrada”.

Escritura offline: fase posterior, tarea T14, con `docs/ARQUITECTURA_OFFLINE.md`. No es día 1. La puerta T-OFFLINE de la rebanada queda `N/A` con este motivo. No hay par cliente+ops ni APK directo.

## 13. Notificaciones push

`N/A`. Motivo: una sola app de personal, sin par cliente+ops, y la distribución no es APK directo (regla `18`). No hay recordatorios push en la v1. La spec del kit `docs/specs/MODULO_NOTIFICACIONES_PUSH.md` no se rellena para este producto.

## 14. Distribución y auto-update

Canal: App Store y Google Play. Versionado en el `pubspec` cuando exista la app (T01).

Auto-update por APK: `N/A` — no hay APK directo. `docs/specs/MODULO_ACTUALIZACION.md` y `docs/PUBLISH_APK.md` no son el canal de esta clínica. El job `build_apk` del YAML, si se deja, solo comprueba que Android compila en `main`. No publica y no sustituye a las tiendas.

La prueba de producto sigue siendo un teléfono físico. Cómo se instala el build de desarrollo (cable, TestFlight, pista interna de Play) se anota en T04, cuando haya aparato. No se inventa aquí.

## 15. CI/CD

Remoto: GitHub Actions. URL: `https://github.com/nuneznayib9/cod-germinacion.git`. Rama por defecto: `main`. Archivo previsto: `.github/workflows/ci.yml`. CD a producción: no.

Jobs previstos (idénticos a `docs/VERIFICACION.md`; todavía no hay corrida verde):

| Job | Comando | Cuándo |
|---|---|---|
| format | `dart format --output=none --set-exit-if-changed .` | PR y `main` |
| analyze | `flutter analyze` | PR y `main` |
| test | `flutter test --coverage` | PR y `main` |
| cobertura | `./scripts/cobertura.ps1 -UsarLcovExistente -Umbral 90 -Rutas lib/dominio,lib/aplicacion` | PR y `main`, proyecto completo |
| build Android | `flutter build apk --release --target-platform android-arm64` | Solo `main`. Compilación, no distribución. |

iOS no sale de ese runner. Se comprueba en un Mac cuando haya, fuera de esta CI. Flutter previsto: `3.32.0`.

Publicar APK (`scripts/upload_apk.ps1`): `N/A` — tiendas.

## 16. Observabilidad y errores

En el plan, el usuario ve un mensaje corto en español y una recuperación (reintentar o volver). No ve códigos crudos. El fallo de guardado no se disfraza de éxito.

Logs del proyecto Supabase de dev cuando exista. Herramienta de crash reporting: se elige antes de staging (Fase 5). No se nombra un proveedor todavía. No hay alertas ni tablero en este plan.

## 17. Pruebas y verificación

Comandos: `docs/VERIFICACION.md`. Evidencia futura: `docs/evidencias/REGISTRO.md`. Hoy no hay fila PASS. No se ejecutó `registro.ps1`.

Día 1, cuando toque implementar: analyze, tests de dominio (auth, RN5, estados de la consulta, RN9), cobertura 90 % en las dos carpetas, y el flujo GWT-1 a GWT-5 en el teléfono. RLS positivo y negativo contra dev, nunca contra prod.

E2E con Patrol es el último paso del proyecto (`T-E2E`), contra dev con seed, jamás prod.

## 18. Operación y runbook

Aún no hay servicio que operar.

- Arranque previsto: la app contra el proyecto Supabase de dev.
- Prod no se toca durante el desarrollo.
- Backup, restauración y rollback: se escriben antes de Fase 6, cuando exista el proyecto. Sin dump inventado.
- Incidente de dato clínico mal guardado: se para, se lee el log, no se “arregla” editando la consulta cerrada.
- Responsable de negocio: Álvaro. Quien construye: Nayib. Guardia: no definida.

## 19. Riesgos y deuda

Los cuatro riesgos del perfil (R1–R4) siguen abiertos. No están aceptados como “da igual”: R1 bloquea T03; R2 y R3 bloquean el DONE del día 1; R4 bloquea factura y cualquier dato de identidad extra.

Deuda consciente del plan, con fecha 2026-12-09:

| Deuda | Responsable | Cuándo se paga |
|---|---|---|
| Identificadores Supabase dev y prod | Álvaro | Antes de T03 |
| País | Álvaro | Antes de documento de identidad o factura |
| Marca y tema | T-TEMA, propuesta del agente | Antes de maquetar |
| Contrato de campos | T-DATOS-ID y T-DATOS | Antes de T-UI |
| Fichas de pantalla | T-UI | Antes de la primera pantalla |
| Escritura offline | T14 | Después de la rebanada en línea |

Deuda del molde (no de esta clínica): `docs/DEUDA_CODIGO_GERMINACION.md`.

## 20. Cierre y entregables

No es el cierre del producto. Es la lista de lo que el plan promete entregar.

| Entregable | Dónde quedará | Estado 2026-12-09 |
|---|---|---|
| App Flutter en las dos tiendas | Play y App Store | No existe el proyecto de app |
| Expediente y specs | `docs/` | Plan escrito |
| Manual por rol | `docs/manual/`, capturas de T-E2E | Plantilla del kit, sin capturas |
| Horas | `docs/BITACORA_DESARROLLO.md` | 90 minutos de esta sesión de plan |

Horas de construcción anteriores: no se inventan. Total registrado a la fecha de este plan: el de la bitácora.

## Estado del expediente

- [x] §§1–8 rellenas.
- [x] §§9–16 rellenas **o** `N/A` + motivo (demo).
- [x] §§17–20 rellenas (proyecto completo).
- [x] §6.1 con salida del challenge (o `N/A` + motivo).
- [ ] Refleja lo construido al cerrar (Fase 7 de `docs/CHECKLIST.md`).
