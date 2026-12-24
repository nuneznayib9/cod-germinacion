# Identidad de clínica y usuario

**Módulo:** Identidad · **Fecha:** 2026-12-09 · **Tarea en `docs/TASKS.md`:** T-DATOS-ID (documento) y T05 (login)

Spec de plan. Los tipos de campo se cierran en T-DATOS-ID dentro de `docs/CONTRATO_DATOS.md`. Aquí no se inventan.

## 1. Objetivo de negocio

Que el personal entre con su cuenta y solo vea la clínica a la que pertenece.

## 2. Roles implicados

| Rol | App | Qué hace en este módulo | Qué no ve |
|---|---|---|---|
| Recepción | Clínica veterinaria | Inicia sesión | El alta de usuarios y el rol ajeno |
| Veterinario | Clínica veterinaria | Inicia sesión | Igual |
| Administrador | Clínica veterinaria | Inicia sesión; más adelante crea usuarios (T13) | Datos de otra clínica |
| No autenticado (modo, no rol) | Clínica veterinaria | Ve el acceso | Todo lo demás |

## 3. Entradas y salidas

| Tipo | Qué | Origen / destino |
|---|---|---|
| Entrada | Correo y contraseña | Supabase Auth |
| Salida | Sesión + rol + `clinica_id` | Servidor. El cliente no elige el rol |

## 4. Contrato de datos

| Entidad | Campo | Tipo | Obligatorio | Quién escribe | Nota |
|---|---|---|---|---|---|
| clinica | id | lo fija T-DATOS-ID | sí | migración / administrador | Una fila en v1 |
| usuario | id, clinica_id, rol | lo fija T-DATOS-ID | sí | servidor | Rol: recepcion, veterinario, administrador |

- [ ] Campos nuevos añadidos también a `docs/CONTRATO_DATOS.md`; dueño del dato definido.

## 5. Reglas y validaciones

| # | Regla | Validada en | Mensaje si falla |
|---:|---|---|---|
| 1 | RN4: sin el `clinica_id` de la sesión no hay lectura | servidor | No se muestra dato ajeno |
| 2 | El cliente no cambia su rol | servidor | Se niega |

## 6. Given / When / Then

**G/W/T 1 — camino feliz**  
Dado un usuario de prueba de la clínica, cuando entra con correo y contraseña, entonces llega a su inicio según el rol.

**G/W/T 2 — validación / error**  
Dado una contraseña incorrecta, cuando intenta entrar, entonces sigue fuera y el mensaje no revela si el correo existe.

**G/W/T 3 — “no puede”**  
Dado un usuario de la clínica A, cuando pide filas de la clínica B, entonces RLS no las devuelve (GWT-8).

## 7. Estados y transiciones

| Estado interno | Desde | Hacia | Quién lo cambia | Copy |
|---|---|---|---|---|
| sin_sesion | — | con_sesion | Auth | Acceso |
| con_sesion | sin_sesion | sin_sesion | la persona, al salir | — |

Una sola app: no hay copy cliente/ops.

## 8. Pantallas implicadas

| Pantalla | Rol(es) | Ficha UI | Cómo se llega |
|---|---|---|---|
| Acceso | todos | T-UI, aún no | Arranque sin sesión |

## 9. Permisos por rol

| Acción | Recepción | Veterinario | Administrador | No autenticado |
|---|---|---|---|---|
| Entrar | W | W | W | — |
| Leer otra clínica | N | N | N | N |
| Cambiar el propio rol | N | N | N | N |

## 10. Comportamiento offline

| Acción | Offline | Qué ve el usuario |
|---|---|---|
| Login y lectura de clínica | bloqueada en el día 1 | No hay sesión fingida |

## 11. Notificaciones

`N/A` — sin push en v1 (perfil C2 y C12).

## 12. Errores y mensajes al usuario

| Situación | Mensaje (español, corto) | Recuperación |
|---|---|---|
| Sin red | No hay conexión. No se inició sesión. | Reintentar |
| Permiso denegado | No tienes acceso a esto. | Volver |
| Error del servidor | No se pudo entrar. | Reintentar |

## 13. Criterios de aceptación

- [ ] Entra y sale un usuario por rol (T05).
- [ ] El caso de otra clínica falla en dev (T03).
- [ ] Caso “no puede” comprobado.
- [ ] Fila PASS en `docs/evidencias/REGISTRO.md`.

## 14. Fuera de alcance

Login social. Cuentas del propietario. Varias clínicas operando a la vez. Alta de usuarios: T13.
