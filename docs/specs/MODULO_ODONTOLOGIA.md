# Odontología

**Módulo:** Odontología · **Fecha:** 2026-12-09 · **Tarea:** T10 · Después de T06. Misma historia, no otro expediente.

## 1. Objetivo de negocio

Registrar una consulta de tipo odontología con el odontograma de la especie y lo que se le hizo a la pieza.

## 2. Roles

Veterinario y administrador escriben. Recepción no ve el módulo. No autenticado tampoco.

## 3. Entradas y salidas

Entrada: consulta tipo odontología; odontograma según perro o gato; hallazgo por pieza (sarro, gingivitis, fractura, ausencia, movilidad); procedimiento (limpieza o extracción) con veterinario, fecha y notas. Salida: todo cuelga de esa consulta, en la ficha de la mascota.

## 4. Contrato de datos

Fórmulas dentales distintas para perro y gato. Otras especies: sin odontograma en v1 (supuesto S6). Campos finos en T10.

- [ ] Contrato al implementar.

## 5. Reglas

| # | Regla | Dónde | Mensaje |
|---:|---|---|---|
| 1 | No hay expediente dental paralelo | servidor | — |
| 2 | El procedimiento pertenece a esa consulta | servidor | Elige la consulta |
| 3 | RN1 si la consulta ya está cerrada | servidor | Añade una corrección |
| 4 | RN5 | servidor | No tienes acceso |

## 6. Given / When / Then

**G/W/T 1** Dado un perro y un veterinario, cuando abre odontología, marca sarro en una pieza y guarda una limpieza ligada a esa consulta, entonces al volver se ve en la misma ficha.  
**G/W/T 2** Dado un gato, cuando abre el odontograma, entonces la fórmula no es la del perro. Dado otra especie, cuando intenta el odontograma, entonces el sistema dice que no aplica.  
**G/W/T 3 — no puede** Dado recepción, cuando intenta guardar un hallazgo, entonces el servidor lo niega.

## 7. Estados

Los de la consulta (borrador, cerrada, anulada). El hallazgo no tiene un ciclo propio fuera de esa consulta.

## 8. Pantallas

Paso dentro de la ficha: tipo de consulta Odontología. Ficha UI en T10, no ahora.

## 9. Permisos

Recepción N. Veterinario y administrador W.

## 10. Offline

Bloqueada hasta T14.

## 11. Notificaciones

`N/A`.

## 12. Errores

«No se pudo guardar la odontología.» «Esta especie no tiene odontograma.» «No tienes acceso.»

## 13. Criterios

- [ ] Perro y gato no comparten fórmula.
- [ ] El procedimiento muestra veterinario, fecha y notas.
- [ ] Recepción negada en servidor.
- [ ] PASS en REGISTRO.

## 14. Fuera de alcance

Radiografía, presupuesto, especies distintas de perro y gato.
