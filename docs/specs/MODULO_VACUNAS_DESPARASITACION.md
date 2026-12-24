# Vacunas y desparasitación

**Módulo:** Vacunas · **Fecha:** 2026-12-09 · **Tarea:** T09 · Después de que la consulta general funcione.

## 1. Objetivo de negocio

Dejar en la ficha la aplicación y la próxima fecha que decidió el veterinario.

## 2. Roles

| Rol | Qué hace | Qué no ve |
|---|---|---|
| Veterinario y administrador | Registran aplicación y próxima fecha | — |
| Recepción | Nada de este módulo | Fechas y dosis |
| No autenticado (modo) | Nada | Todo |

## 3. Entradas y salidas

Entrada: mascota, tipo (vacuna o desparasitación), fecha de aplicación, próxima fecha escrita por el veterinario, nota. Salida: línea en la misma ficha.

## 4. Contrato de datos

Entidades en T09. `clinica_id` obligatorio. Sin campo calculado de próxima fecha.

- [ ] Contrato al implementar.

## 5. Reglas

| # | Regla | Dónde | Mensaje |
|---:|---|---|---|
| 1 | RN6: la próxima fecha la escribe el veterinario | servidor | Indica la próxima fecha o déjala vacía. El sistema no la calcula |
| 2 | RN5 | servidor | No tienes acceso |

## 6. Given / When / Then

**G/W/T 1** Dado un veterinario, cuando registra la vacuna y escribe la próxima fecha, entonces la ficha muestra esa fecha, no otra.  
**G/W/T 2** Dado el mismo caso sin próxima fecha, cuando guarda la aplicación, entonces no aparece una fecha inventada.  
**G/W/T 3 — no puede** Dado recepción, cuando intenta guardar la vacuna, entonces el servidor lo niega.

## 7. Estados

Aplicada queda registrada. No se borra para “corregir”: se añade otra fila o un addendum, decisión fina en T09 sin romper RN1 si cuelga de una consulta cerrada.

## 8. Pantallas

Dentro de la ficha. Ficha UI al abrir T09.

## 9. Permisos

Recepción N. Veterinario y administrador W. No autenticado N.

## 10. Offline

Bloqueada hasta T14. Sin éxito mudo.

## 11. Notificaciones

`N/A`. El sistema no avisa solo la fecha.

## 12. Errores

«No se pudo guardar.» «No tienes acceso a las vacunas.»

## 13. Criterios

- [ ] La fecha mostrada es la escrita.
- [ ] Recepción recibe negación del servidor.
- [ ] PASS en REGISTRO.

## 14. Fuera de alcance

Calendario automático, compra de biológicos, SMS.
