# Bitácora de desarrollo

Registro de sesiones reales: retrospectiva + base de cobro. Se abre en `CG.plan` y se actualiza en **cada** sesión.  
El total alimenta el cierre (Fase 7 de `docs/CHECKLIST.md`, expediente §20).  
Puerta DONE: `docs/RECETA_MENOS_REWORK.md` §Puerta DONE.

**Proyecto:** Clínica veterinaria · **Tarifa / unidad de cobro:** _(pendiente — no se pactó en esta sesión)_

## Reglas

1. **Una fila = una ejecución real.** Si no se trabajó, no hay fila.
2. **No inventar minutos.** Inicio y fin observados; si no se anotó, escribir `_(sin registro)_`, no un estimado.
3. Tareas tocadas: IDs de `docs/TASKS.md` (`T01`, `T-UX`, `T-PUSH`…). Sin ID = trabajo no planificado; anotarlo igual.
4. Resultado: qué quedó comprobable, no qué se intentó. La evidencia va en `docs/evidencias/REGISTRO.md`.
5. Bloqueos: causa real (CLI, permisos, decisión pendiente, dispositivo). Si se repite, es candidato a ficha en `docs/LECCIONES_APRENDIDAS.md`.
6. Cada sesión cierra con **1 error / 1 acierto**.
7. Totales acumulados al final; se recalculan al cerrar cada sesión **con el script**, no a mano: `.\scripts\bitacora_totales.ps1` compara la suma de las filas con la fila `TOTAL` y avisa si no cuadran (o si Inicio–Fin no da los minutos escritos); `-Actualizar` reescribe `TOTAL` y la tabla «Totales para cierre». Las filas `_(sin registro)_` no se estiman ni suman.
8. Prohibido: nombres de personas ajenas al equipo, secretos, datos de clientes.

## Sesiones

| Fecha | Sesión | Inicio | Fin | Minutos | Tareas tocadas (T0x) | Resultado | Bloqueos |
|---|---:|---|---|---:|---|---|---|
| 2026-12-09 | 1 | 10:30 | 12:00 | 90 | T-UX, plan | Clarify, Specify, challenge, T-UX y plan escritos. Siguiente: CG.implement T01. Minutos estimados de esta sesión, pedidos al cerrarla. Sin código Flutter. | Ninguno |
| 2026-12-09 | 2 | 11:19 | 11:36 | 17 | app `app/` | App Flutter en `app/`: dominio, pantallas del flujo, datos de prueba en el dispositivo. `flutter analyze` sin issues. `flutter test`: 15 passed. No es DONE: sin PASS en REGISTRO. | Ninguno |
| 2026-12-22 | 3 | 00:56 | 01:55 | 59 | app `app/` | Control de cuidado y ficha para el tutor, sin cuenta del propietario. Páginas ilustradas; las imágenes se muestran completas. `flutter analyze` sin issues. `flutter test` de widgets: 8 passed. No es DONE: sin PASS en REGISTRO. | El disco C: se llenó en una corrida anterior; esa corrida no cuenta como prueba |
| **TOTAL** | — | — | — | **166** | — | **2,8 h acumuladas** | — |

## Minutos por bloque (para saber dónde se va el tiempo)

Una fila por bloque del orden canónico (`docs/RECETA_MENOS_REWORK.md`). Se suma lo dedicado al bloque **aunque abarque varias sesiones**: es lo que permite decidir qué puerta acortar y cuál dejar como está.

| # | Bloque | Minutos reales | ¿Hubo rework? | Nota |
|---|---|---:|---|---|
| 1 | Clarify + perfil | 20 | ☐ | 2026-12-09 |
| 2 | Specify (G/W/T) + Challenge | 25 | ☐ | 2026-12-09 |
| 3b | **T-UX** Actor UX | 20 | ☐ | 2026-12-09. Sin fichas de pantalla |
| 4 | Plan + TASKS | 25 | ☐ | 2026-12-09 sesión 1. Esos cuatro bloques suman 90 |
| 5 | T01 scaffold + T02 CI | _(0)_ | ☐ | primera CI verde: coste real de arranque |
| 6 | T03/T04 datos + smoke | _(0)_ | ☐ | |
| 7 | T05 auth + tests del núcleo | _(0)_ | ☐ | |
| 8 | **T-DATOS** contrato de datos | _(0)_ | ☐ | |
| 8b | **T-TEMA** tema + galería | _(0)_ | ☐ | incluye las preguntas al dueño |
| 9 | **T-UI** fichas + `puedeAbrir` | _(0)_ | ☐ | |
| 10 | T06 flujo crítico en dispositivo | _(0)_ | ☐ | |
| 11-12 | T-PUSH + T-OFFLINE | _(0)_ | ☐ | o `N/A` + motivo |
| 13 | T07 auto-update + publicación | _(0)_ | ☐ | |
| 14 | **Módulos de feature** (T08+: cada rebanada tras el flujo crítico) | 76 | ☐ | 2026-12-09 sesión 2 (17) y 2026-12-22 sesión 3 (59). Control de cuidado, ficha del tutor y páginas ilustradas. No cierra T10 ni T11 |
| — | Tests de dominio y cobertura (control 2b) | _(0)_ | ☐ | minutos de escribir tests, aparte del bloque |
| — | **Corrección de errores** (todo lo no planificado) | _(0)_ | — | si supera al resto, el molde falló antes |

Lectura honesta: si el rework está marcado en 10 (flujo crítico), casi siempre el tiempo se ahorraba en 8 o 9. Si el bloque de corrección de errores crece, la respuesta no es "programar más rápido": es apretar la puerta anterior.

## Cierre por sesión (1 error / 1 acierto)

### Sesión 1 — 2026-12-09

- **Error:** El proyecto Supabase y el país siguen sin dato. No se inventaron para “completar” el plan.
- **Acierto:** El backlog quedó en el orden canónico. La primera TODO es T01 y no hay DOING.
- **¿Ficha nueva en `docs/LECCIONES_APRENDIDAS.md`?** ☐ Sí ☑ No — no hubo fallo de implementación; fue cierre de documentos.

### Sesión 2 — 2026-12-09

- **Error:** El primer `flutter test` de widgets no pulsaba «Entrar»: el botón quedaba bajo el alto de 600 px del banco de pruebas.
- **Acierto:** `flutter analyze` quedó sin issues y `flutter test` en 15 passed. La app distingue guardado en el dispositivo de la nube.
- **¿Ficha nueva en `docs/LECCIONES_APRENDIDAS.md`?** ☐ Sí ☑ No — el fallo era del alto del test, no un patrón de la app.

### Sesión 3 — 2026-12-22

- **Error:** Las ilustraciones se recortaban con `BoxFit.cover` y una altura fija; solo se veía una franja.
- **Acierto:** Cada página muestra la ilustración completa. El control de cuidado usa solo la fecha que escribe el veterinario. El tutor no tiene cuenta.
- **¿Ficha nueva en `docs/LECCIONES_APRENDIDAS.md`?** ☐ Sí ☑ No — el recorte se corrigió en el widget compartido; no se abrió ficha en esta pausa.

## Totales para cierre

| Concepto | Valor |
|---|---|
| Sesiones registradas | 3 |
| Minutos totales | 166 |
| Horas totales (minutos ÷ 60) | 2,8 |
| Sesiones con bloqueo | 1 |
| Fichas de lecciones añadidas | 0 |

- [x] Todas las ejecuciones tienen fila (inicio/fin/minutos). Sesiones 1, 2 y 3.
- [x] Tabla de minutos por bloque completa y cuadrada con el total de sesiones.
- [x] Total recalculado y coherente con las filas (`.\scripts\bitacora_totales.ps1` en exit 0).
- [x] 1 error / 1 acierto por sesión.
- [ ] Total volcado en el cierre de Fase 7. El expediente §20 no se reescribió. El producto no está cerrado.
