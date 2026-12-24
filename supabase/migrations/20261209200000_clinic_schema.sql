-- Clínica veterinaria (desarrollo). Sin claves.
-- Identificadores en inglés. UUID. Toda fila de negocio lleva clinic_id,
-- salvo la clínica (es la raíz), el perfil de Auth y la membership (lleva clinic_id).

create extension if not exists pgcrypto;

create table if not exists clinics (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null default '',
  address text not null default ''
);

create table if not exists staff_profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text not null,
  email text not null,
  login_name text not null default '',
  license_number text,
  active boolean not null default true
);

create table if not exists memberships (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references staff_profiles (id) on delete cascade,
  clinic_id uuid not null references clinics (id) on delete cascade,
  role text not null,
  active boolean not null default true,
  constraint memberships_role_chk check (
    role in ('clinic_admin', 'veterinarian', 'receptionist', 'assistant')
  ),
  constraint memberships_user_clinic_uq unique (user_id, clinic_id)
);

create table if not exists owners (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  name text not null,
  phone text not null default ''
);

create table if not exists pets (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  owner_id uuid not null references owners (id) on delete cascade,
  name text not null,
  species text not null,
  sex text not null default 'unknown',
  status text not null default 'active',
  constraint pets_species_chk check (species in ('dog', 'cat')),
  constraint pets_sex_chk check (sex in ('male', 'female', 'unknown')),
  constraint pets_status_chk check (
    status in ('active', 'deceased', 'transferred', 'lost')
  )
);

create table if not exists clinical_alerts (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  kind text not null,
  label text not null,
  constraint clinical_alerts_kind_chk check (kind in ('allergy', 'chronic'))
);

create table if not exists weight_records (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  kilograms numeric not null,
  recorded_at timestamptz not null,
  constraint weight_records_kg_chk check (kilograms > 0)
);

create table if not exists consultations (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  author_user_id uuid not null references staff_profiles (id),
  kind text not null,
  status text not null default 'draft',
  subjective text not null default '',
  objective text not null default '',
  assessment text not null default '',
  plan text not null default '',
  photos jsonb not null default '[]'::jsonb,
  vitals jsonb not null default '{}'::jsonb,
  signed_by_user_id uuid references staff_profiles (id),
  signed_at timestamptz,
  opened_at timestamptz not null default now(),
  constraint consultations_kind_chk check (kind in ('general', 'dentistry')),
  constraint consultations_status_chk check (status in ('draft', 'closed_signed'))
);

create table if not exists addenda (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  consultation_id uuid not null references consultations (id) on delete cascade,
  reason text not null default '',
  body text not null,
  signed_by_user_id uuid not null references staff_profiles (id),
  signed_at timestamptz not null
);

create table if not exists prescriptions (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  consultation_id uuid not null unique references consultations (id) on delete cascade,
  drug_name text not null,
  mg_per_kg numeric not null,
  weight_kg numeric not null,
  veterinarian_confirmed boolean not null default false,
  prescriber_license text,
  issued boolean not null default false,
  administration_route text not null default '',
  frequency text not null default ''
);

create table if not exists dental_charts (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  consultation_id uuid not null unique references consultations (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  species text not null,
  findings jsonb not null default '[]'::jsonb,
  procedures jsonb not null default '[]'::jsonb,
  constraint dental_charts_species_chk check (species in ('dog', 'cat'))
);

create table if not exists appointments (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  veterinarian_user_id uuid not null references staff_profiles (id),
  starts_at timestamptz not null,
  duration_minutes integer not null,
  reason text not null,
  status text not null,
  constraint appointments_status_chk check (
    status in (
      'scheduled', 'confirmed', 'in_progress', 'completed', 'cancelled', 'no_show'
    )
  )
);

create table if not exists vaccinations (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  product_name text not null,
  manufacturer text not null default '',
  batch_number text not null default '',
  applied_at timestamptz,
  next_due_at timestamptz,
  veterinarian_id uuid not null references staff_profiles (id),
  notes text not null default ''
);

create table if not exists dewormings (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  pet_id uuid not null references pets (id) on delete cascade,
  product_name text not null,
  active_ingredient text not null default '',
  weight_at_application numeric,
  dose text not null default '',
  route text not null default '',
  applied_at timestamptz,
  next_due_at timestamptz,
  veterinarian_id uuid not null references staff_profiles (id),
  notes text not null default ''
);

create table if not exists inventory_items (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  name text not null,
  unit text not null,
  min_stock integer not null,
  unit_cost integer not null,
  constraint inventory_items_min_chk check (min_stock >= 0),
  constraint inventory_items_cost_chk check (unit_cost >= 0)
);

create table if not exists inventory_movements (
  id uuid primary key default gen_random_uuid(),
  clinic_id uuid not null references clinics (id) on delete cascade,
  item_id uuid not null references inventory_items (id) on delete cascade,
  kind text not null,
  quantity integer not null,
  quantity_delta integer not null,
  reason text not null,
  actor_user_id uuid not null references staff_profiles (id),
  at timestamptz not null,
  consultation_id uuid references consultations (id),
  constraint inventory_movements_kind_chk check (
    kind in ('purchase_in', 'clinical_use', 'adjustment', 'loss', 'expired')
  ),
  constraint inventory_movements_qty_chk check (quantity > 0),
  constraint inventory_movements_delta_chk check (quantity_delta <> 0)
);

create index if not exists owners_clinic_idx on owners (clinic_id);
create index if not exists pets_clinic_idx on pets (clinic_id);
create index if not exists clinical_alerts_pet_idx on clinical_alerts (pet_id);
create index if not exists weight_records_pet_idx on weight_records (pet_id);
create index if not exists consultations_clinic_idx on consultations (clinic_id);
create index if not exists consultations_pet_idx on consultations (pet_id);
create index if not exists addenda_consultation_idx on addenda (consultation_id);
create index if not exists appointments_clinic_idx on appointments (clinic_id);
create index if not exists vaccinations_pet_idx on vaccinations (pet_id);
create index if not exists dewormings_pet_idx on dewormings (pet_id);
create index if not exists inventory_items_clinic_idx on inventory_items (clinic_id);
create index if not exists inventory_movements_item_idx on inventory_movements (item_id);
create index if not exists memberships_clinic_idx on memberships (clinic_id);

-- Rol activo del usuario en una clínica. security definer para no recursar en RLS.
create or replace function clinic_role(target uuid)
returns text
language sql
stable
security definer
set search_path = public
as $$
  select m.role
  from memberships m
  join staff_profiles s on s.id = m.user_id
  where m.user_id = auth.uid()
    and m.clinic_id = target
    and m.active
    and s.active
  limit 1
$$;

create or replace function clinic_member(target uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select clinic_role(target) is not null
$$;

create or replace function is_any_clinic_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from memberships m
    join staff_profiles s on s.id = m.user_id
    where m.user_id = auth.uid()
      and m.role = 'clinic_admin'
      and m.active
      and s.active
  )
$$;

create or replace function shares_clinic(target uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select target = auth.uid()
    or exists (
      select 1
      from memberships mine
      join memberships theirs on theirs.clinic_id = mine.clinic_id
      join staff_profiles s on s.id = mine.user_id
      where mine.user_id = auth.uid()
        and mine.active
        and s.active
        and theirs.user_id = target
        and theirs.active
    )
$$;

create or replace function prevent_closed_consultation_update()
returns trigger
language plpgsql
as $$
begin
  if old.status = 'closed_signed' then
    raise exception 'closed_signed';
  end if;
  return new;
end;
$$;

create or replace function protect_unit_cost()
returns trigger
language plpgsql
as $$
begin
  if new.unit_cost is distinct from old.unit_cost
     and clinic_role(new.clinic_id) is not null
     and clinic_role(new.clinic_id) is distinct from 'clinic_admin' then
    raise exception 'unit_cost';
  end if;
  return new;
end;
$$;

create or replace function guard_movement_write()
returns trigger
language plpgsql
as $$
declare
  actor text;
begin
  if tg_op = 'UPDATE' or tg_op = 'DELETE' then
    raise exception 'movement_immutable';
  end if;
  actor := clinic_role(new.clinic_id);
  if actor is null and auth.uid() is null then
    return new;
  end if;
  if actor = 'clinic_admin' then
    return new;
  end if;
  if actor = 'veterinarian'
     and new.kind = 'clinical_use'
     and new.consultation_id is not null then
    return new;
  end if;
  raise exception 'role_cannot_move_stock';
end;
$$;

drop trigger if exists consultations_closed_guard on consultations;
create trigger consultations_closed_guard
before update on consultations
for each row execute function prevent_closed_consultation_update();

drop trigger if exists inventory_items_unit_cost_guard on inventory_items;
create trigger inventory_items_unit_cost_guard
before update on inventory_items
for each row execute function protect_unit_cost();

drop trigger if exists inventory_movements_guard on inventory_movements;
create trigger inventory_movements_guard
before insert or update or delete on inventory_movements
for each row execute function guard_movement_write();

alter table clinics enable row level security;
alter table staff_profiles enable row level security;
alter table memberships enable row level security;
alter table owners enable row level security;
alter table pets enable row level security;
alter table clinical_alerts enable row level security;
alter table weight_records enable row level security;
alter table consultations enable row level security;
alter table addenda enable row level security;
alter table prescriptions enable row level security;
alter table dental_charts enable row level security;
alter table appointments enable row level security;
alter table vaccinations enable row level security;
alter table dewormings enable row level security;
alter table inventory_items enable row level security;
alter table inventory_movements enable row level security;

-- clinics
drop policy if exists clinics_select on clinics;
create policy clinics_select on clinics
for select to authenticated
using (clinic_member(id));

drop policy if exists clinics_update on clinics;
create policy clinics_update on clinics
for update to authenticated
using (clinic_role(id) = 'clinic_admin')
with check (clinic_role(id) = 'clinic_admin');

-- staff
drop policy if exists staff_profiles_select on staff_profiles;
create policy staff_profiles_select on staff_profiles
for select to authenticated
using (shares_clinic(id));

drop policy if exists staff_profiles_insert on staff_profiles;
create policy staff_profiles_insert on staff_profiles
for insert to authenticated
with check (is_any_clinic_admin());

drop policy if exists staff_profiles_update on staff_profiles;
create policy staff_profiles_update on staff_profiles
for update to authenticated
using (is_any_clinic_admin() and shares_clinic(id))
with check (is_any_clinic_admin() and shares_clinic(id));

-- memberships
drop policy if exists memberships_select on memberships;
create policy memberships_select on memberships
for select to authenticated
using (clinic_member(clinic_id));

drop policy if exists memberships_insert on memberships;
create policy memberships_insert on memberships
for insert to authenticated
with check (clinic_role(clinic_id) = 'clinic_admin');

drop policy if exists memberships_update on memberships;
create policy memberships_update on memberships
for update to authenticated
using (clinic_role(clinic_id) = 'clinic_admin')
with check (clinic_role(clinic_id) = 'clinic_admin');

-- Filas de la clínica que cualquier miembro activo lee y escribe.
-- owners, pets, alerts, weights, appointments tienen reglas propias debajo.

drop policy if exists owners_select on owners;
create policy owners_select on owners
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists owners_insert on owners;
create policy owners_insert on owners
for insert to authenticated with check (clinic_member(clinic_id));
drop policy if exists owners_update on owners;
create policy owners_update on owners
for update to authenticated
using (clinic_member(clinic_id))
with check (clinic_member(clinic_id));

drop policy if exists pets_select on pets;
create policy pets_select on pets
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists pets_insert on pets;
create policy pets_insert on pets
for insert to authenticated with check (clinic_member(clinic_id));
drop policy if exists pets_update on pets;
create policy pets_update on pets
for update to authenticated
using (clinic_member(clinic_id))
with check (clinic_member(clinic_id));

drop policy if exists clinical_alerts_select on clinical_alerts;
create policy clinical_alerts_select on clinical_alerts
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists clinical_alerts_insert on clinical_alerts;
create policy clinical_alerts_insert on clinical_alerts
for insert to authenticated with check (clinic_member(clinic_id));
drop policy if exists clinical_alerts_update on clinical_alerts;
create policy clinical_alerts_update on clinical_alerts
for update to authenticated
using (clinic_member(clinic_id))
with check (clinic_member(clinic_id));
drop policy if exists clinical_alerts_delete on clinical_alerts;
create policy clinical_alerts_delete on clinical_alerts
for delete to authenticated using (clinic_member(clinic_id));

drop policy if exists weight_records_select on weight_records;
create policy weight_records_select on weight_records
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists weight_records_insert on weight_records;
create policy weight_records_insert on weight_records
for insert to authenticated with check (clinic_member(clinic_id));

-- Consultas: recepción no inserta ni actualiza. El asistente no firma.
drop policy if exists consultations_select on consultations;
create policy consultations_select on consultations
for select to authenticated using (clinic_member(clinic_id));

drop policy if exists consultations_insert on consultations;
create policy consultations_insert on consultations
for insert to authenticated
with check (
  clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'assistant')
  and status <> 'closed_signed'
);

drop policy if exists consultations_update on consultations;
create policy consultations_update on consultations
for update to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'assistant'))
with check (
  clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'assistant')
  and (
    status <> 'closed_signed'
    or clinic_role(clinic_id) in ('clinic_admin', 'veterinarian')
  )
);

-- Addenda: solo quien puede firmar. La corrección de una consulta cerrada es un insert.
drop policy if exists addenda_select on addenda;
create policy addenda_select on addenda
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists addenda_insert on addenda;
create policy addenda_insert on addenda
for insert to authenticated
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));

-- Recetas: recepción no escribe. El dominio solo deja emitir al veterinario.
drop policy if exists prescriptions_select on prescriptions;
create policy prescriptions_select on prescriptions
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists prescriptions_insert on prescriptions;
create policy prescriptions_insert on prescriptions
for insert to authenticated
with check (clinic_role(clinic_id) = 'veterinarian');
drop policy if exists prescriptions_update on prescriptions;
create policy prescriptions_update on prescriptions
for update to authenticated
using (clinic_role(clinic_id) = 'veterinarian')
with check (clinic_role(clinic_id) = 'veterinarian');

-- Odontología: mismo límite que el análisis clínico (no recepción, no asistente).
drop policy if exists dental_charts_select on dental_charts;
create policy dental_charts_select on dental_charts
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists dental_charts_insert on dental_charts;
create policy dental_charts_insert on dental_charts
for insert to authenticated
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));
drop policy if exists dental_charts_update on dental_charts;
create policy dental_charts_update on dental_charts
for update to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'))
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));

-- Citas: el asistente no agenda.
drop policy if exists appointments_select on appointments;
create policy appointments_select on appointments
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists appointments_insert on appointments;
create policy appointments_insert on appointments
for insert to authenticated
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'receptionist'));
drop policy if exists appointments_update on appointments;
create policy appointments_update on appointments
for update to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'receptionist'))
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'receptionist'));

-- Vacunas y desparasitación: recepción y asistente no escriben.
drop policy if exists vaccinations_select on vaccinations;
create policy vaccinations_select on vaccinations
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists vaccinations_insert on vaccinations;
create policy vaccinations_insert on vaccinations
for insert to authenticated
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));
drop policy if exists vaccinations_update on vaccinations;
create policy vaccinations_update on vaccinations
for update to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'))
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));

drop policy if exists dewormings_select on dewormings;
create policy dewormings_select on dewormings
for select to authenticated using (clinic_member(clinic_id));
drop policy if exists dewormings_insert on dewormings;
create policy dewormings_insert on dewormings
for insert to authenticated
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));
drop policy if exists dewormings_update on dewormings;
create policy dewormings_update on dewormings
for update to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'))
with check (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian'));

-- Inventario: recepción no entra. El asistente lee y no mueve stock.
-- El veterinario no edita el producto (unit_cost incluido): solo el admin.
drop policy if exists inventory_items_select on inventory_items;
create policy inventory_items_select on inventory_items
for select to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'assistant'));
drop policy if exists inventory_items_insert on inventory_items;
create policy inventory_items_insert on inventory_items
for insert to authenticated
with check (clinic_role(clinic_id) = 'clinic_admin');
drop policy if exists inventory_items_update on inventory_items;
create policy inventory_items_update on inventory_items
for update to authenticated
using (clinic_role(clinic_id) = 'clinic_admin')
with check (clinic_role(clinic_id) = 'clinic_admin');

drop policy if exists inventory_movements_select on inventory_movements;
create policy inventory_movements_select on inventory_movements
for select to authenticated
using (clinic_role(clinic_id) in ('clinic_admin', 'veterinarian', 'assistant'));
drop policy if exists inventory_movements_insert on inventory_movements;
create policy inventory_movements_insert on inventory_movements
for insert to authenticated
with check (
  clinic_role(clinic_id) = 'clinic_admin'
  or (
    clinic_role(clinic_id) = 'veterinarian'
    and kind = 'clinical_use'
    and consultation_id is not null
  )
);

revoke all on table
  clinics, staff_profiles, memberships, owners, pets, clinical_alerts,
  weight_records, consultations, addenda, prescriptions, dental_charts,
  appointments, vaccinations, dewormings, inventory_items, inventory_movements
from anon, public;

grant select, insert, update, delete on table
  clinics, staff_profiles, memberships, owners, pets, clinical_alerts,
  weight_records, consultations, addenda, prescriptions, dental_charts,
  appointments, vaccinations, dewormings, inventory_items, inventory_movements
to authenticated;

revoke all on function clinic_role(uuid) from public, anon;
revoke all on function clinic_member(uuid) from public, anon;
revoke all on function is_any_clinic_admin() from public, anon;
revoke all on function shares_clinic(uuid) from public, anon;
grant execute on function clinic_role(uuid) to authenticated;
grant execute on function clinic_member(uuid) to authenticated;
grant execute on function is_any_clinic_admin() to authenticated;
grant execute on function shares_clinic(uuid) to authenticated;

notify pgrst, 'reload schema';
