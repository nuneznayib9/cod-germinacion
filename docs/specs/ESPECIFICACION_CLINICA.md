# Especificación — Clínica veterinaria

Fecha: 2026-12-09. Sustituye el borrador «VetSaaS Pro» como spec de producto. Ese título no es la marca. El nombre visible es **Clínica veterinaria**.

El código de esta entrega está en `app/`. Compila y los tests de dominio pasan. **No está DONE:** no hay fila PASS en `docs/evidencias/REGISTRO.md`.

## Qué se conserva

- **Multi-tenant.** Todo registro lleva `clinic_id`. Un usuario puede tener varias clínicas en `clinic_memberships` y elige la activa. La lectura filtra por la clínica activa.
- **Roles de clínica:** `clinic_admin`, `veterinarian`, `receptionist`, `assistant`. No hay `super_admin`.
- **RBAC.** Recepción no escribe evaluación, no prescribe y no firma. El asistente tampoco. El veterinario prescribe y firma. `clinic_admin` puede firmar una consulta y **no** edita una nota `closed_signed`. Prescribir queda en el veterinario: la confirmación es `veterinarian_confirmed`.
- **Consulta SOAP.** `draft` se edita. `closed_signed` es inmutable. La corrección es un addendum firmado, solo después del cierre.
- **Receta.** Ninguna línea se emite sola. Hace falta confirmación del veterinario y licencia. Si falta la licencia, la línea no queda emitida. La calculadora muestra mg/kg × peso = mg totales y no cierra la receta.
- **Mascota.** No hay borrado físico. Estados: `active`, `deceased`, `transferred`, `lost`.
- **Cabecera.** `visibleAlerts` junta alergias y crónicos y se muestra antes de consultar o prescribir.
- **Fotos.** Cuatro ángulos opcionales, con `skip_reason`. No bloquean el guardado.
- **Peso.** Tabla aparte (`weight_records`), no una columna de la mascota.
- **Signos vitales.** Si el valor sale del rango de referencia, se avisa. El aviso no es un diagnóstico.
- **Idioma.** Identificadores de código y de esquema en inglés. UI en español e inglés (arb) desde el inicio.
- **Capas.** UI / estado (Riverpod) / datos. Los widgets no llaman a la red. Navegación GoRouter. La guardia niega a recepción (y a quien no tenga el rol) las rutas de firmar y de receta.
- **Nube prevista.** Supabase: Postgres + Auth + Storage + RLS. Sin `service_role` en la app. Sin emulador. El proyecto de nube **no existe**: hoy el proveedor es `InMemoryClinicRepository`. Confirma el guardado solo en el dispositivo (`storedInClinicCloud` queda en false) y la UI no dice que guardó en la nube.
- **En línea.** Si no hay confirmación, no se muestra éxito. No hay SQLite ni PIN en esta versión.

## Odontología (entra, en la misma historia)

El borrador la omitió. El usuario ya la había pedido. No es un expediente paralelo.

- Tipo de consulta `dentistry` en la misma historia que la SOAP.
- Odontograma por especie. Fórmula Triadan modificada: perro 42 piezas, gato 30. No son la misma lista.
- Hallazgo por pieza que **exista** en esa especie: `tartar`, `gingivitis`, `fracture`, `missing`, `mobility`.
- Procedimiento ligado a la consulta: `cleaning`, `extraction` (la extracción exige una pieza de esa fórmula).

## Fuera de esta app (Fase 2, sin código)

Stripe, compras en tiendas (IAP), WhatsApp, impresión Bluetooth, portal QR del tutor, `super_admin` break-glass, peluquería, guardería, POS, IA, factura electrónica, dashboard de ingresos.

También queda solo nombrado, sin implementar:

- Descuento de stock en borrador: **no se descuenta en borrador**. El inventario no entra en esta entrega.
- PDF legal de la receta con QR. El paso de ahora es la línea confirmada en pantalla.
- País no confirmado: no se cita una ley ni un esquema de factura.

## Seed de prueba (local)

Una clínica. Cuatro usuarios (admin, veterinario, recepción, asistente) con clave visible solo en la pantalla de acceso, marcada como local. Un tutor. Un perro con alergia a un fármaco. Un gato. Pesos en la tabla aparte.

## Dónde encaja Supabase

Cuando exista el proyecto de dev, una clase nueva en `app/lib/features/clinic/data/` implementa `ClinicRepository`. El ack del servidor pone `confirmed` en true. Hasta ese ack la UI no muestra éxito. La clave `service_role` no viaja en el cliente.
