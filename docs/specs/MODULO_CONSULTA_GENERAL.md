# Consulta de medicina general

**Módulo:** Flujo crítico · **Fecha:** 2026-12-09 · **Tarea:** T06, contrato en T-DATOS

Hecho del día 1. Odontología no entra aquí.

## 1. Objetivo de negocio

Dejar registrada la consulta y volver a verla en la ficha.

## 2. Roles implicados

| Rol | App | Qué hace | Qué no ve |
|---|---|---|---|
| Recepción | Clínica veterinaria | Propietario y mascota | Diagnóstico e historia |
| Veterinario | Clínica veterinaria | Todo el flujo, incluida la consulta | Usuarios y precios |
| Administrador | Clínica veterinaria | Lo mismo que el veterinario en este módulo | — |
| No autenticado (modo) | Clínica veterinaria | Nada | Todo |

## 3. Entradas y salidas

| Tipo | Qué | Origen / destino |
|---|---|---|
| Entrada | Propietario, mascota (especie, raza, edad o nacimiento, peso, foto), consulta (motivo, anamnesis, diagnóstico, tratamiento) | Formulario → Postgres y Storage |
| Salida | Ficha con la consulta confirmada | Misma app, al volver a entrar |

## 4. Contrato de datos

Tipos en T-DATOS. Ya cerrado: `clinica_id` en cada fila; consulta en borrador, cerrada o anulada; addendum con usuario, fecha y hora; propietario activo o archivado.

- [ ] Campos nuevos añadidos también a `docs/CONTRATO_DATOS.md`.

## 5. Reglas y validaciones

| # | Regla | Validada en | Mensaje si falla |
|---:|---|---|---|
| 1 | RN5 recepción no escribe diagnóstico | servidor | No tienes acceso a la historia |
| 2 | RN1 cerrada no se edita en silencio | servidor | La consulta está cerrada. Añade una corrección |
| 3 | RN9 sin confirmación no hay éxito | cliente y servidor | No se pudo guardar |
| 4 | RN2 archivar, no borrar | servidor | — |
| 5 | Mascota sin especie no se guarda | ambas | Falta la especie |

## 6. Given / When / Then

Los del expediente: GWT-1, GWT-2, GWT-3 (feliz), GWT-4 (no puede), GWT-5, GWT-6, GWT-7. No se copian para no tener dos redacciones.

## 7. Estados y transiciones

| Estado interno | Desde | Hacia | Quién | Copy (una sola app) |
|---|---|---|---|---|
| borrador | — | cerrada, anulada | Veterinario o administrador | Borrador |
| cerrada | borrador | anulada | Veterinario o administrador | Cerrada |
| anulada | borrador o cerrada | — | Veterinario o administrador | Anulada |

De cerrada no se vuelve a borrador. La corrección es addendum, no un estado nuevo de la consulta.

Propietario: activo → archivado. No hay vuelta por borrado.

## 8. Pantallas implicadas

Pasos UX, fichas en T-UI: Acceso, Propietarios, Mascota, Ficha, Consulta.

## 9. Permisos por rol

Ver `docs/ACTOR_UX_UI.md` §F, filas de propietarios, mascotas, ficha y consulta. Recepción = N en diagnóstico.

## 10. Comportamiento offline

| Acción | Offline | Qué ve el usuario |
|---|---|---|
| Guardar consulta, mascota o propietario | bloqueada | No se pudo guardar. Nada de “registrada” |

## 11. Notificaciones

`N/A` — sin push en v1.

## 12. Errores y mensajes al usuario

| Situación | Mensaje | Recuperación |
|---|---|---|
| Sin red | No se pudo guardar. Revisa la conexión. | Reintentar |
| Permiso denegado | No tienes acceso a la historia. | Volver |
| Consulta cerrada | La consulta está cerrada. Añade una corrección. | Abrir addendum |
| Error del servidor | No se pudo guardar. | Reintentar |

## 13. Criterios de aceptación

- [ ] GWT-3 en el teléfono físico.
- [ ] GWT-4 negado por el servidor, no solo por la UI.
- [ ] GWT-5: corte de red o error, y el texto de éxito no aparece.
- [ ] Fila PASS en REGISTRO (T06).

## 14. Fuera de alcance

Odontología, vacunas, receta, inventario, citas, portal del dueño.
