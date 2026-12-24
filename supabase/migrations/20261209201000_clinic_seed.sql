-- Semilla de desarrollo. Sin claves ni contraseñas.
-- Los usuarios de Auth ya existen; el perfil se cuelga de auth.users por correo.
-- Tutor y mascotas solo se insertan si todavía no están.

insert into clinics (id, name, phone, address)
values (
  'a1000000-0000-4000-8000-000000000001',
  'Clínica veterinaria',
  '',
  ''
)
on conflict (id) do update
set name = excluded.name;

insert into staff_profiles (id, display_name, email, login_name, license_number, active)
select u.id, 'Ada Admin', u.email, u.email, null, true
from auth.users u
where lower(u.email) = 'ada.admin@clinica.test'
on conflict (id) do update
set display_name = excluded.display_name,
    email = excluded.email,
    login_name = excluded.login_name,
    active = true;

insert into staff_profiles (id, display_name, email, login_name, license_number, active)
select u.id, 'Vera Vet', u.email, u.email, 'VET-001', true
from auth.users u
where lower(u.email) = 'vera.vet@clinica.test'
on conflict (id) do update
set display_name = excluded.display_name,
    email = excluded.email,
    login_name = excluded.login_name,
    license_number = excluded.license_number,
    active = true;

insert into staff_profiles (id, display_name, email, login_name, license_number, active)
select u.id, 'Rita Reception', u.email, u.email, null, true
from auth.users u
where lower(u.email) = 'rita.reception@clinica.test'
on conflict (id) do update
set display_name = excluded.display_name,
    email = excluded.email,
    login_name = excluded.login_name,
    active = true;

insert into staff_profiles (id, display_name, email, login_name, license_number, active)
select u.id, 'Alex Assistant', u.email, u.email, null, true
from auth.users u
where lower(u.email) = 'alex.assistant@clinica.test'
on conflict (id) do update
set display_name = excluded.display_name,
    email = excluded.email,
    login_name = excluded.login_name,
    active = true;

insert into memberships (user_id, clinic_id, role, active)
select s.id, 'a1000000-0000-4000-8000-000000000001', 'clinic_admin', true
from staff_profiles s
where lower(s.email) = 'ada.admin@clinica.test'
on conflict (user_id, clinic_id) do update
set role = excluded.role, active = true;

insert into memberships (user_id, clinic_id, role, active)
select s.id, 'a1000000-0000-4000-8000-000000000001', 'veterinarian', true
from staff_profiles s
where lower(s.email) = 'vera.vet@clinica.test'
on conflict (user_id, clinic_id) do update
set role = excluded.role, active = true;

insert into memberships (user_id, clinic_id, role, active)
select s.id, 'a1000000-0000-4000-8000-000000000001', 'receptionist', true
from staff_profiles s
where lower(s.email) = 'rita.reception@clinica.test'
on conflict (user_id, clinic_id) do update
set role = excluded.role, active = true;

insert into memberships (user_id, clinic_id, role, active)
select s.id, 'a1000000-0000-4000-8000-000000000001', 'assistant', true
from staff_profiles s
where lower(s.email) = 'alex.assistant@clinica.test'
on conflict (user_id, clinic_id) do update
set role = excluded.role, active = true;

insert into owners (id, clinic_id, name, phone)
select
  'a1000000-0000-4000-8000-000000000002',
  'a1000000-0000-4000-8000-000000000001',
  'Ana Ruiz',
  '3005550199'
where not exists (
  select 1 from owners
  where clinic_id = 'a1000000-0000-4000-8000-000000000001'
    and name = 'Ana Ruiz'
);

insert into pets (id, clinic_id, owner_id, name, species, sex, status)
select
  'a1000000-0000-4000-8000-000000000003',
  'a1000000-0000-4000-8000-000000000001',
  o.id,
  'Luna',
  'dog',
  'female',
  'active'
from owners o
where o.clinic_id = 'a1000000-0000-4000-8000-000000000001'
  and o.name = 'Ana Ruiz'
  and not exists (
    select 1 from pets p
    where p.clinic_id = o.clinic_id and p.name = 'Luna'
  );

insert into pets (id, clinic_id, owner_id, name, species, sex, status)
select
  'a1000000-0000-4000-8000-000000000004',
  'a1000000-0000-4000-8000-000000000001',
  o.id,
  'Miso',
  'cat',
  'male',
  'active'
from owners o
where o.clinic_id = 'a1000000-0000-4000-8000-000000000001'
  and o.name = 'Ana Ruiz'
  and not exists (
    select 1 from pets p
    where p.clinic_id = o.clinic_id and p.name = 'Miso'
  );

insert into clinical_alerts (id, clinic_id, pet_id, kind, label)
select
  'a1000000-0000-4000-8000-000000000005',
  p.clinic_id,
  p.id,
  'allergy',
  'carprofen'
from pets p
where p.clinic_id = 'a1000000-0000-4000-8000-000000000001'
  and p.name = 'Luna'
  and not exists (
    select 1 from clinical_alerts a
    where a.pet_id = p.id and a.kind = 'allergy' and a.label = 'carprofen'
  );

insert into weight_records (id, clinic_id, pet_id, kilograms, recorded_at)
select
  'a1000000-0000-4000-8000-000000000006',
  p.clinic_id,
  p.id,
  18.2,
  '2026-12-01T00:00:00Z'
from pets p
where p.name = 'Luna'
  and p.clinic_id = 'a1000000-0000-4000-8000-000000000001'
  and not exists (
    select 1 from weight_records w where w.pet_id = p.id and w.kilograms = 18.2
  );

insert into weight_records (id, clinic_id, pet_id, kilograms, recorded_at)
select
  'a1000000-0000-4000-8000-000000000007',
  p.clinic_id,
  p.id,
  4.1,
  '2026-12-01T00:00:00Z'
from pets p
where p.name = 'Miso'
  and p.clinic_id = 'a1000000-0000-4000-8000-000000000001'
  and not exists (
    select 1 from weight_records w where w.pet_id = p.id and w.kilograms = 4.1
  );
