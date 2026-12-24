# Agenda

**Módulo:** Citas · **Fecha:** 2026-12-09 · **Tarea:** T08 · Después de T06. No es el día 1.

## 1. Objetivo de negocio

Que recepción deje la cita y el veterinario la vea.

## 2. Roles implicados

| Rol | Qué hace | Qué no ve |
|---|---|---|
| Recepción | Crea y cambia citas | El diagnóstico de la consulta |
| Veterinario | Ve y atiende desde la cita hacia la ficha | — |
| Administrador | Lo mismo que el veterinario en este módulo | — |
| No autenticado (modo) | Nada | Todo |

## 3. Entradas y salidas

| Tipo | Qué | Origen / destino |
|---|---|---|
| Entrada | Propietario, mascota, fecha y hora, nota breve | Personal → `cita` con `clinica_id` |
| Salida | La cita sigue al volver a entrar | Misma app |

## 4. Contrato de datos

La entidad `cita` se detalla al abrir T08, en `CONTRATO_DATOS.md`, no antes. Lleva `clinica_id`. No guarda diagnóstico.

- [ ] Campos en el contrato al implementar.

## 5. Reglas y validaciones

| # | Regla | Validada en | Mensaje si falla |
|---:|---|---|---|
| 1 | Sin mascota de la clínica no hay cita | servidor | Elige la mascota |
| 2 | RN4 | servidor | — |
| 3 | RN9 | cliente | No se pudo guardar la cita |

## 6. Given / When / Then

**G/W/T 1** Dado recepción y una mascota de su clínica, cuando crea la cita, entonces sigue visible al volver a entrar.  
**G/W/T 2** Dado una cita sin mascota, cuando guarda, entonces no se crea.  
**G/W/T 3 — no puede** Dado recepción, cuando intenta escribir el diagnóstico desde la cita, entonces el servidor lo niega.

## 7. Estados y transiciones

Se fijan en T08 (propuesta de arranque, reversible hasta el contrato): programada, cancelada. Cancelar no borra la fila. Copy único.

## 8. Pantallas

Ficha UI en el momento de T08, no en este plan: lista del día y alta. Cómo se llega: destino Citas, solo si `puedeAbrir` es W.

## 9. Permisos

Recepción, veterinario y administrador: W. No autenticado: N. Diagnóstico desde aquí: N para recepción.

## 10. Offline

Bloqueada en tanto T14 no esté hecha. Sin “cita guardada” si la nube no confirma.

## 11. Notificaciones

`N/A` — sin push ni WhatsApp.

## 12. Errores

Sin red: «No se pudo guardar la cita.» Permiso: «No tienes acceso.» Servidor: reintentar.

## 13. Criterios de aceptación

- [ ] Cita visible al reingresar, en el teléfono.
- [ ] Recepción no guarda diagnóstico.
- [ ] PASS en REGISTRO.

## 14. Fuera de alcance

Recordatorios, sala de espera, pagos.
