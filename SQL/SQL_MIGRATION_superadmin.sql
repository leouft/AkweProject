-- Execute once in the Supabase SQL Editor to allow the new profile.
ALTER TABLE public.usuarios
    DROP CONSTRAINT IF EXISTS usuarios_perfil_check;

ALTER TABLE public.usuarios
    ADD CONSTRAINT usuarios_perfil_check
    CHECK (perfil IN ('admin', 'leitor', 'superadmin'));

-- After applying the migration, promote exactly one trusted existing admin:
-- UPDATE public.usuarios
-- SET perfil = 'superadmin'
-- WHERE username = 'REPLACE_WITH_TRUSTED_USERNAME'
--   AND perfil = 'admin';