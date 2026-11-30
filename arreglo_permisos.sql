-- Permisos para que la página (anon / authenticated) pueda usar las tablas
grant usage on schema public to anon, authenticated;
grant select on all tables in schema public to anon, authenticated;
grant insert, update, delete on all tables in schema public to authenticated;
grant insert on solicitud_apoyo to anon;
grant usage, select on all sequences in schema public to anon, authenticated;
