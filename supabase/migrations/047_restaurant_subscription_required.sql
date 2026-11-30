-- Los restaurantes pagan 10 €/mes desde el principio: sin suscripción activa no pueden publicar mesas.
-- Exentos: el admin y el servicio interno (auth.uid() nulo, p. ej. scripts de administración).
create or replace function public.tg_require_subscription_to_publish()
returns trigger
language plpgsql security definer set search_path = public as $$
declare
  v_role text;
  v_status text;
  v_admin boolean;
begin
  if auth.uid() is null then
    return new;
  end if;
  select role, subscription_status, coalesce(is_admin, false)
    into v_role, v_status, v_admin
    from public.profiles where id = new.host_id;
  if v_admin or v_role is distinct from 'restaurant' then
    return new;
  end if;
  if v_status is null or v_status not in ('active', 'trialing') then
    raise exception 'SUBSCRIPTION_REQUIRED';
  end if;
  return new;
end $$;

drop trigger if exists require_subscription_to_publish on public.dining_tables;
create trigger require_subscription_to_publish
  before insert on public.dining_tables
  for each row execute function public.tg_require_subscription_to_publish();
