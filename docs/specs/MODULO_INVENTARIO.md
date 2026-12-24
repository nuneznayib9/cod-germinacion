# Inventario

**Módulo:** Inventario · **Fecha:** 2026-12-09 · **Tarea:** T12 · No es contabilidad.

## 1. Objetivo de negocio

Que cada cambio de stock quede con nombre, fecha, motivo y cantidad.

## 2. Roles

| Rol | Qué hace | Qué no ve |
|---|---|---|
| Veterinario | Registra uso clínico ligado a una consulta | Precios de compra y el valor del stock |
| Administrador | Stock completo y valor, más todos los tipos de movimiento | No lleva contabilidad |
| Recepción | Nada | Todo el módulo |
| No autenticado (modo) | Nada | Todo |

## 3. Entradas y salidas

Entrada: tipo (entrada, uso clínico, ajuste, pérdida, vencido), cantidad, motivo, usuario, fecha, `clinica_id`. El uso clínico exige `consulta_id`. Salida: el movimiento sigue listado. El saldo se entiende sumando movimientos, no borrándolos.

## 4. Contrato de datos

Entidad `movimiento_stock` en T12. Inmutable.

- [ ] Contrato al implementar.

## 5. Reglas

| # | Regla | Dónde | Mensaje |
|---:|---|---|---|
| 1 | RN7: no se borra un movimiento para cuadrar | servidor | Registra un ajuste |
| 2 | Uso clínico sin consulta | servidor | Elige la consulta |
| 3 | Veterinario no escribe precio de compra | servidor | No tienes acceso al valor |

## 6. Given / When / Then

**G/W/T 1** Dado un administrador, cuando registra una entrada con cantidad y motivo, entonces el movimiento queda con su usuario y su fecha.  
**G/W/T 2** Dado un saldo que no cuadra, cuando alguien intenta borrar un movimiento, entonces el servidor no lo borra.  
**G/W/T 3 — no puede** Dado recepción, cuando intenta ver el inventario, entonces no hay filas. Dado un veterinario, cuando intenta guardar un precio de compra, entonces el servidor lo niega.

## 7. Estados

El movimiento no tiene “anulado por delete”. Un ajuste es otra fila.

## 8. Pantallas

Ficha UI en T12. Dos entradas distintas: consumo desde la consulta (veterinario) y stock (solo administrador).

## 9. Permisos

Ver §F de `ACTOR_UX_UI.md`: uso clínico W para veterinario y administrador; stock y valor solo administrador.

## 10. Offline

Bloqueada hasta T14. Un uso no confirmado no baja el stock en la pantalla como si ya hubiera pasado.

## 11. Notificaciones

`N/A`.

## 12. Errores

«No se pudo registrar el movimiento.» «No tienes acceso al inventario.»

## 13. Criterios

- [ ] Borrar movimiento falla.
- [ ] El veterinario no guarda el precio de compra.
- [ ] PASS en REGISTRO.

## 14. Fuera de alcance

Contabilidad, factura, compras a proveedor con pago.
