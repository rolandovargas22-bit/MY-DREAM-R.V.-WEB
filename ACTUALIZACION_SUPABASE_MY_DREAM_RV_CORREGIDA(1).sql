-- MY DREAM R.V. PUNTA CANA
-- Actualización aditiva basada en las columnas verificadas en Supabase.
-- No elimina tablas, columnas ni registros existentes.

-- La tabla servicios ya contiene los campos necesarios para el HTML actualizado:
-- id, titulo, nombre, categoria, descripcion, imagen_portada, galeria (jsonb),
-- idioma (jsonb), publicado (bool), orden (int4), creado_en, actualizado_en,
-- precio (text) y video (text). Por eso no se altera esa tabla.

-- Ampliamos excursiones, que actualmente solo tiene id y titulo.
ALTER TABLE public.excursiones
  ADD COLUMN IF NOT EXISTS descripcion text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS categoria text NOT NULL DEFAULT 'Excursiones',
  ADD COLUMN IF NOT EXISTS imagen_portada text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS galeria jsonb NOT NULL DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS video text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS idioma jsonb NOT NULL DEFAULT '{}'::jsonb,
  ADD COLUMN IF NOT EXISTS publicado boolean NOT NULL DEFAULT true,
  ADD COLUMN IF NOT EXISTS orden integer NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS creado_en timestamptz NOT NULL DEFAULT now(),
  ADD COLUMN IF NOT EXISTS actualizado_en timestamptz NOT NULL DEFAULT now();

-- site_settings ya contiene id, wa, fb, ig, tt, created_at y updated_at.
-- No se modifica para conservar el número y los enlaces guardados.

-- IMPORTANTE: este archivo no cambia las políticas RLS ni los permisos.
-- Revisaremos las políticas existentes antes de configurar acceso público/admin.
