# Comandos de verificación

Mismos comandos en local y en la CI del **remoto del perfil** (GitHub Actions o GitLab CI).  
Orden y puerta DONE: `docs/RECETA_MENOS_REWORK.md`.  
Política de jobs: `docs/CI_CD.md` (format + analyze + test en PR/MR y default; build arm64 solo en default).

Comandos previstos para Clínica veterinaria (Flutter + Supabase). **No se han ejecutado.** No hay PASS. Deben ser idénticos a `.github/workflows/ci.yml`. Flutter de arranque del YAML: `3.32.0`.

| Control | Comando exacto | Resultado esperado | Aplica |
|---|---|---|---|
| Formato | `dart format --output=none --set-exit-if-changed .` | exit 0 | **sí** (Flutter) — job CI en PR y `main` |
| Lint/análisis | `flutter analyze` | exit 0 | **sí** — PR y `main` |
| Tests del núcleo | `flutter test --coverage` (crear en T05/T06; cuáles: `docs/PRUEBAS_AUTOMATIZABLES.md` A1–A6) | exit 0 | **sí** desde rebanada — PR y `main` |
| Cobertura de dominio | `./scripts/cobertura.ps1 -UsarLcovExistente -Umbral 90 -Rutas lib/dominio,lib/aplicacion` después de `flutter test --coverage`. En local PowerShell, el mismo script con `.\` | exit 0: ≥ 90 % y 0 archivos de dominio al 0 % | **sí** — proyecto completo — PR y `main` |
| Build artefacto | `flutter build apk --release --target-platform android-arm64` | APK arm64 que solo demuestra que Android compila | **sí en CI, solo `main`.** No es el canal de distribución (Play y App Store). `scripts/build_apk.ps1` no publica esta clínica |
| Rules / RLS | contra el proyecto Supabase de **dev**: caso + y caso − (recepción no escribe diagnóstico; otra `clinica_id` no se lee). Sin emulador | el caso − no devuelve ni escribe; el + sí | **Fase 2D**, cuando exista el proyecto. Job CI opcional, no está en el YAML base |
| Publicar update | — | — | **N/A** — Play Store y App Store. No hay APK directo. `scripts/upload_apk.ps1` no aplica |
| Pre-flight Firebase | — | — | **no** — la ruta es D2 |
| Pre-flight Supabase | Pre-flight ruta B de `docs/database/CONECTAR_BD.md` contra el proyecto de dev. Comando concreto cuando el dueño cree el proyecto y se anote el id. No se inventa aquí | Proyecto de dev seleccionado, distinto de prod | **sí**, en T03. Hoy bloqueado: identificadores pendientes |
| Seed día 1 | SQL o script en el repo, idempotente, tres roles sintéticos. Contraseñas solo en `.env` | roles de prueba listos en dev | **sí**, en T03. Nunca en prod |
| Contrato de datos (T-DATOS) | Checklist §G de `CONTRATO_DATOS.md`: campos, estados con copy por app, permisos con caso negativo, repo+proveedor | §G completo antes de maquetar | **sí** si hay UI con datos |
| Tema visual (T-TEMA) | Ficha de `TEMA_VISUAL.md` completa + **galería de componentes** abierta en el dispositivo del perfil (claro y oscuro si aplica, con texto agrandado del sistema) | ficha sin pendientes; galería aprobada por el dueño; contraste AA; ningún estado solo por color | **sí** si hay UI — antes de maquetar |
| Visibilidad por rol | Recorrer la app con cada rol: nav real vs matriz `puedeAbrir` (`ACTOR_UX_UI.md` §F) | sin pantalla huérfana ni acción prohibida visible | **sí** si hay roles |
| UI limpia (producción) | `.\scripts\auditar_ui.ps1` — acciones vacías, `catch` vacío, placeholders, datos de ejemplo, rutas huérfanas | 0 bloqueantes (exit 0) | **sí** si hay UI |
| Smoke producto | 1 acción DoD en **dispositivo del perfil** | visible / OK | **sí** |
| Smoke cloud | 1 escritura desde dispositivo → consola | documento visible | sí si nube |
| Push bidireccional (T-PUSH) | — | — | **N/A** — una sola app de personal; no hay par cliente+ops; no es APK directo |
| Push: logs + IAM Function | — | — | **N/A** — no hay push ni Functions de aviso en v1 |
| Humo offline (T-OFFLINE) | En el día 1: cortar la red al guardar y comprobar que no aparece éxito | La UI no dice que la consulta quedó registrada | **N/A como puerta de la rebanada** (día 1 en línea). La escritura con cola es T14. El criterio de honestidad (RN9) sí se prueba en T06 |
| E2E `T-E2E` (último paso) | `patrol test` contra **dev/staging con seed** (jamás prod), tras respaldo verificado | recorridos verdes por rol + capturas en `docs/manual/capturas/<rol>/`; después, Patrol retirado y release final publicado | **sí, al cerrar el proyecto**; `N/A` + motivo si el dueño renuncia |
| Secretos | escaneo / revisión | sin secretos en repo | sí |

## Qué comprueba una máquina y qué comprueba una persona

Reparto completo en `docs/PRUEBAS_AUTOMATIZABLES.md`: tests baratos (A1–A6), auditoría por script (`auditar_ui.ps1`, `upload_apk.ps1`) y lo irreducible (push real en background, update en un 2.º teléfono, percepción visual, aceptación del dueño). Un control que puede pasar de manual a test, se pasa; el que no, se ejecuta y se registra con `-Manual`.

## Ante un fallo

Antes de tocar código: **leer el log** (regla `22`, `docs/DIAGNOSTICO_POR_LOGS.md`). El arreglo se verifica repitiendo el comando que falló, no uno parecido.

## Dispositivo de prueba

Teléfono físico Android o iOS. **No** Chrome ni emulador como estándar. El modelo aún no está anotado (supuesto S5).

El canal de entrega es Play Store y App Store. Un APK de la CI no se entrega como versión de la clínica. Cómo se instala el build de desarrollo se anota en T04, en el aparato real.

## Evidencia

Cada PASS en `docs/evidencias/REGISTRO.md`: fase, comando, resultado, entorno, commit/artefacto, URL pipeline si aplica. **Sin esa fila no hay DONE.**

La fila no se escribe a mano: `scripts/registro.ps1 -Tarea "T05" -Comando "flutter test"` ejecuta, captura el código de salida y el commit, y la inserta. Pasos observados (smoke, push, offline, update) van con `-Manual "<qué se observó>" -Resultado PASS`.

**Push + offline (fail closed):** en productos Android APK o par cliente+ops, T-PUSH y T-OFFLINE exigen fila PASS (o `N/A` + motivo explícito, p. ej. web-only). Sin evidencia **no** marcar DONE / “proceso listo”.

