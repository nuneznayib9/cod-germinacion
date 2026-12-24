# Usuarios y configuración

**Módulo:** Clínica · **Fecha:** 2026-12-09 · **Tarea:** T13

## 1. Objetivo de negocio

Que el administrador dé de alta al personal y deje configurada la única clínica de la v1.

## 2. Roles

Solo el administrador escribe. Veterinario y recepción no ven este módulo. No autenticado tampoco.

## 3. Entradas y salidas

Entrada: correo del personal, rol (recepcion, veterinario, administrador), datos mínimos de la clínica. Salida: el usuario entra con ese rol. `clinica_id` el de la v1.

## 4. Contrato de datos

Reusa `usuario` y `clinica` de T-DATOS-ID. Sin planes ni precios.

- [ ] Si T13 añade campos, van al contrato en ese momento.

## 5. Reglas

| # | Regla | Dónde | Mensaje |
|---:|---|---|---|
| 1 | El rol lo asigna el servidor, no el nuevo usuario | servidor | — |
| 2 | RN4 | servidor | — |
| 3 | No se crea una segunda clínica operativa en v1 | servidor | — |

## 6. Given / When / Then

**G/W/T 1** Dado el administrador, cuando crea un usuario de recepción, entonces esa persona entra y no ve la historia.  
**G/W/T 2** Dado un correo ya usado en la clínica, cuando lo crea otra vez, entonces no hay dos usuarios.  
**G/W/T 3 — no puede** Dado un veterinario, cuando intenta abrir usuarios o cambiar su rol a administrador, entonces el servidor lo niega.

## 7. Estados

Usuario activo. La baja de personal se detalla en T13 sin borrar la autoría de sus consultas y movimientos.

## 8. Pantallas

Destino Usuarios y destino Configuración, solo administrador. Ficha UI en T13.

## 9. Permisos

Administrador W. Resto N.

## 10. Offline

Bloqueada.

## 11. Notificaciones

`N/A`. Sin correo transaccional decidido. Si T13 necesita un correo de invitación, se anota entonces; no se asume un proveedor hoy.

## 12. Errores

«No se pudo crear el usuario.» «No tienes acceso.»

## 13. Criterios

- [ ] El usuario nuevo entra con el rol asignado.
- [ ] El veterinario no se asciende solo.
- [ ] PASS en REGISTRO.

## 14. Fuera de alcance

SaaS, facturación de la suscripción del software, varias clínicas operando.
