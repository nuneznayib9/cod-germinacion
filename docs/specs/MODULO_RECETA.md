# Receta

**Módulo:** Receta PDF · **Fecha:** 2026-12-09 · **Tarea:** T11

## 1. Objetivo de negocio

Entregar un PDF que salga de una consulta ya escrita por el veterinario.

## 2. Roles

Veterinario y administrador generan la receta. Recepción no. No autenticado no.

## 3. Entradas y salidas

Entrada: una consulta de la clínica y el texto que escribió el veterinario. Salida: PDF. El sistema no redacta el tratamiento.

## 4. Contrato de datos

`receta` con `consulta_id` y `clinica_id`. Detalle en T11.

- [ ] Contrato al implementar.

## 5. Reglas

| # | Regla | Dónde | Mensaje |
|---:|---|---|---|
| 1 | RN8: sin consulta no hay receta | servidor | La receta sale de una consulta |
| 2 | El sistema no prescribe | no existe esa función | — |
| 3 | RN5 | servidor | No tienes acceso |

## 6. Given / When / Then

**G/W/T 1** Dado un veterinario y una consulta con tratamiento, cuando pide el PDF, entonces el archivo muestra ese tratamiento y la mascota.  
**G/W/T 2** Dado una consulta sin tratamiento, cuando pide el PDF, entonces no se inventa el texto.  
**G/W/T 3 — no puede** Dado recepción, cuando intenta emitir la receta, entonces el servidor lo niega. Dado cualquiera, cuando intenta una receta sin consulta, entonces no se crea.

## 7. Estados

Emitida. Corregir una receta de consulta cerrada sigue RN1: no se reescribe la consulta en silencio.

## 8. Pantallas

Desde la consulta. Ficha UI en T11.

## 9. Permisos

Recepción N. Veterinario y administrador W.

## 10. Offline

Bloqueada. Sin PDF “generado” si no hubo confirmación.

## 11. Notificaciones

`N/A`. No se envía por WhatsApp.

## 12. Errores

«No se pudo generar la receta.» «No tienes acceso.»

## 13. Criterios

- [ ] El PDF corresponde a la consulta indicada.
- [ ] Recepción negada.
- [ ] PASS en REGISTRO.

## 14. Fuera de alcance

Firma digital, envío al dueño, factura.
