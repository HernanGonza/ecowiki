-- 005_space_privado.sql — Espacios privados: no se listan ni se pueden leer sin un rol en ellos
-- (el administrador global los ve siempre). Sin rol, la API responde 404 como con un espacio inexistente.
ALTER TABLE spaces ADD COLUMN privado boolean NOT NULL DEFAULT false;
