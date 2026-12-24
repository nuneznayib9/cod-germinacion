# Análisis de reglas de negocio — `CG.challenge`

Herramienta para **cuestionar** las reglas del flujo crítico antes de programarlas. Barata aquí, cara después.

**Cuándo:** después de `CG.specify` (G/W/T listos) y **antes** de `CG.plan`.  
**Salida:** tabla de §F copiada en `docs/EXPEDIENTE_TECNICO.md` §6.1.  
**Alcance:** solo reglas del **flujo crítico**. En demo, máximo ~6 reglas (`docs/MODO_DEMO.md`).  
Puerta DONE: `docs/RECETA_MENOS_REWORK.md` §Puerta DONE.

**Proyecto:** Clínica veterinaria · **Fecha del challenge:** 2026-12-09 · **Dueño de las reglas:** Álvaro (responsable de la clínica / del producto).

## Para qué sirve

- Convierte frases sueltas del cliente en reglas verificables (o en preferencias descartables).
- Descubre permisos y estados que faltan **antes** de la matriz `puedeAbrir` (`docs/ACTOR_UX_UI.md`) y de rules/RLS.
- Añade los G/W/T “no puede” que casi siempre faltan en `CG.specify`.

`N/A` solo si el flujo **no** tiene restricciones por rol ni por estado — con motivo escrito en §6.1 y en `docs/CHECKLIST.md`. Aquí no aplica: hay rol y hay estado.

## Cómo ejecutarlo

1. Listar las reglas del flujo crítico (una frase cada una, sin adornos).
2. Pasar cada regla por la batería §D. Anotar solo lo que cambia algo.
3. Cerrar cada regla como **Confirmada** o **Excepción** con quién lo decide.
4. Volcar la tabla §F en el expediente §6.1 y crear/ajustar los G/W/T afectados.
5. Si aparece un rol o pantalla nueva: se actualiza el Actor UX **antes** que la UI.

Hecho el 2026-12-09. No aparecieron roles nuevos. Las fichas de pantalla siguen en T-UI.

## C) Reglas candidatas

| # | Regla (1 frase) | Origen | ¿Toca el flujo crítico? |
|---:|---|---|---|
| RN1 | Una consulta cerrada no se edita en silencio; la corrección es un addendum con usuario, fecha y hora. | Clínica / Álvaro, 2026-12-09 | ☑ Sí ☐ No |
| RN2 | Un propietario con historia se archiva, no se borra. | Clínica / Álvaro | ☑ Sí ☐ No |
| RN3 | Si la mascota cambia de propietario, se conserva la historia y queda registro del cambio. | Clínica / Álvaro | ☑ Sí ☐ No |
| RN4 | Un usuario de una clínica no lee datos de otra (RLS por `clinica_id`). | Clínica / Álvaro | ☑ Sí ☐ No |
| RN5 | Recepción no escribe diagnóstico ni historia. | Clínica / Álvaro | ☑ Sí ☐ No |
| RN6 | La próxima fecha de vacuna o desparasitación la pone el veterinario; el sistema no la calcula. | Clínica / Álvaro | ☐ Sí ☑ No — módulo posterior, misma constitución |
| RN7 | Cada movimiento de stock queda con usuario, fecha, motivo y cantidad; no se borra para cuadrar. | Clínica / Álvaro | ☐ Sí ☑ No — módulo posterior |
| RN8 | La receta sale de una consulta; el sistema no prescribe solo. | Clínica / Álvaro | ☐ Sí ☑ No — módulo posterior |
| RN9 | Un guardado no confirmado por la nube no se muestra como éxito. | Clínica / Álvaro | ☑ Sí ☐ No |

## D) Batería de desafío (10 preguntas)

Aplicar a cada regla. Respuesta corta; si la respuesta es “no sé”, es una decisión pendiente, no una regla.

| # | Pregunta | Qué destapa |
|---:|---|---|
| 1 | ¿Quién puede hacerlo y quién **no**? | Roles, matriz `puedeAbrir`, caso “no puede” |
| 2 | ¿Qué pasa si el estado **ya cambió** antes de la acción? | Transiciones válidas, carreras |
| 3 | ¿Se puede **deshacer**? ¿Hasta cuándo y quién? | Reversibilidad, auditoría |
| 4 | ¿Qué pasa **sin red**? | Offline honesto (`docs/OFFLINE.md`) |
| 5 | ¿Qué pasa si **dos usuarios** actúan a la vez? | Concurrencia, bloqueo, último gana |
| 6 | ¿Qué pasa si el dato llega **vacío o duplicado**? | Validación, idempotencia |
| 7 | ¿**Quién paga el error** si la regla falla? | Impacto real, prioridad |
| 8 | ¿Es **regla** o **preferencia**? | Lo opinable no bloquea la rebanada |
| 9 | ¿**Caduca** o cambia con el tiempo/turno/temporada? | Fechas, vigencias, configuración |
| 10 | ¿Aplica a **todos los roles** o solo a algunos? | Excepciones por rol |

Aplicación (solo lo que cambia el diseño):

| Regla | Qué quedó cerrado al cuestionarla |
|---|---|
| RN1 | Estados: borrador, cerrada, anulada. Solo el borrador se edita. Cerrar no se deshace editando; se anula o se añade un addendum. Dos guardados a la vez sobre el borrador: gana el que la nube confirmó último, y el otro recibe error, no un silencio. Sin red: no se cierra “en local”. Es regla, no preferencia. Aplica a quien escribe la consulta (veterinario y administrador). |
| RN2 | Archivar lo puede hacer el personal que ya administra propietarios. Nadie borra. Sin red no se archiva “y ya”. Es regla. |
| RN3 | No se parte la historia. El registro del cambio lleva usuario y fecha. Recepción puede registrar el traspaso porque ya registra propietarios y mascotas; no por eso ve el diagnóstico. Es regla. |
| RN4 | Aplica a todos los roles y a todas las tablas. La v1 tiene una clínica; el id va igual. Un usuario no elige otra clínica en el cliente. Es regla. |
| RN5 | Recepción no tiene una “excepción de urgencia”. Si hace falta un diagnóstico, lo escribe un veterinario. Es regla. El caso “no puede” es GWT-4. |
| RN6 | No hay cálculo por especie, peso ni calendario. Si el veterinario no pone fecha, no hay próxima fecha. Recepción no la escribe. Es regla del módulo, no del día 1. |
| RN7 | Un ajuste es otro movimiento, no un delete. El veterinario no toca el valor de compra. Es regla del módulo. |
| RN8 | Sin consulta no hay receta. No hay botón “sugerir tratamiento”. Es regla del módulo. |
| RN9 | Aplica a todos los roles y a todo guardado del día 1. Reintento explícito. No hay cola. Es regla. El error lo paga la confianza del clínico: por eso bloquea el DONE. |

Extras: no hay push en v1. El copy de estado de la consulta es uno solo (una app): Borrador, Cerrada, Anulada. El addendum no es un cuarto estado de la consulta.

## E) Preguntas abiertas (bloquean Plan)

| # | Pregunta | Quién responde | Fecha límite |
|---:|---|---|---|
| — | Ninguna bloquea el plan. | — | — |

Siguen pendientes y **no** bloquean estas reglas: identificador del proyecto Supabase (bloquea T03, no el plan) y país (bloquea factura y documento de identidad extra, ambos fuera del día 1).

## F) Salida (se copia al expediente §6.1)

| Regla | ¿Confirmada o excepción? | Quién decide | Efecto en G/W/T | Efecto en permisos |
|---|---|---|---|---|
| RN1 | ☑ Confirmada ☐ Excepción | Álvaro | GWT-6 | Solo se edita el borrador. Addendum con usuario, fecha y hora. Recepción no escribe la consulta. |
| RN2 | ☑ Confirmada ☐ Excepción | Álvaro | GWT-7 | Archivar sí; borrar el propietario con historia no. |
| RN3 | ☑ Confirmada ☐ Excepción | Álvaro | GWT-8 | Historial intacto + fila de cambio. |
| RN4 | ☑ Confirmada ☐ Excepción | Álvaro | GWT-8 | RLS por `clinica_id` en todas las tablas. Rol no editable por el cliente. |
| RN5 | ☑ Confirmada ☐ Excepción | Álvaro | GWT-4 | Recepción sin historia, diagnóstico, vacunas, recetas, inventario ni usuarios. Negado en servidor. |
| RN6 | ☑ Confirmada ☐ Excepción | Álvaro | Spec de vacunas, no el día 1 | La fecha la escribe el veterinario (o el administrador). El sistema no la calcula. |
| RN7 | ☑ Confirmada ☐ Excepción | Álvaro | Spec de inventario | Movimiento inmutable. Veterinario: solo uso clínico de una consulta. Administrador: stock y valor. |
| RN8 | ☑ Confirmada ☐ Excepción | Álvaro | Spec de receta | Solo desde una consulta. Sin prescripción automática. |
| RN9 | ☑ Confirmada ☐ Excepción | Álvaro | GWT-5 | Sin confirmación de la nube no hay mensaje de éxito. |

## G) Cierre del challenge

- [x] Todas las reglas del flujo crítico pasaron la batería.
- [x] Cada excepción tiene responsable y efecto declarado. No hubo excepciones; todas quedaron confirmadas con dueño Álvaro.
- [x] Los G/W/T nuevos están en el expediente §5 (al menos un “no puede”).
- [x] Los efectos en permisos están reflejados en `docs/ACTOR_UX_UI.md` §B, §C y el borrador §F por módulo. Las filas por pantalla esperan a T-UI.
- [x] Tabla §F copiada en el expediente §6.1 (o `N/A` + motivo).
- [x] `docs/CHECKLIST.md` Fase 1 sincronizado.
