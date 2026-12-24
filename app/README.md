# Clínica veterinaria

App Flutter del personal de la clínica. Esta carpeta es el proyecto (`clinica_veterinaria`). El kit de Código Germinación sigue en la raíz del repo.

La sección Estudio está en el inicio.

Con la URL y la anon key de desarrollo, la app lee y escribe en el proyecto Supabase `clinica-veterinaria-dev`. Si faltan esas defines, abre con el texto «Falta la conexión con la clínica» y no dice que guardó. La `service_role` no va en la app.

## Cómo abrirla en Chrome

Desde `app`, con `app/.env` ya lleno (no se commitea):

```powershell
cd app
powershell -File tool\dart_defines.ps1
C:\src\flutter\bin\flutter.bat run -d chrome --dart-define-from-file=dart_defines.json
```

El build web, sin publicarlo:

```powershell
C:\src\flutter\bin\flutter.bat build web --dart-define-from-file=dart_defines.json
```

`dart_defines.json` queda fuera de git. No pongas la anon key en `lib/`.

Comprobaciones:

```powershell
C:\src\flutter\bin\flutter.bat analyze
C:\src\flutter\bin\flutter.bat test
```

En el acceso de desarrollo hay cuatro correos. La clave se ve en esa pantalla: `Clinica-dev-2026`.

- ada.admin@clinica.test — administración
- vera.vet@clinica.test — veterinaria, licencia VET-001
- rita.reception@clinica.test — recepción
- alex.assistant@clinica.test — asistencia

Los tests de dominio siguen con el repositorio en memoria. No usan la red.
