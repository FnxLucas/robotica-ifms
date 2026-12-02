-- Etapa 2. Execute após preencher e-mail e hash BCrypt dos cadastros legados.
BEGIN;

ALTER TABLE estudante
    ALTER COLUMN email SET NOT NULL,
    ALTER COLUMN senha_hash SET NOT NULL;

ALTER TABLE coordenador
    ALTER COLUMN email SET NOT NULL,
    ALTER COLUMN senha_hash SET NOT NULL;

-- As credenciais BCrypt já são obrigatórias. Remova a senha em texto puro da N1.
ALTER TABLE coordenador
    DROP COLUMN IF EXISTS senha;

COMMIT;
