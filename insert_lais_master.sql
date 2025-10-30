-- Script para criar usuário Master para Lais Felix
-- Execute este script diretamente no banco de dados MySQL

-- 1. Inserir o usuário na tabela users
INSERT INTO users (name, email, cpf, password, created_at, updated_at) 
VALUES (
    'Lais Felix',
    'lais.felix@talentosconsultoria.com.br',
    '00000000000', -- CPF fictício, ajuste conforme necessário
    '$2y$10$UVuXVte13c7hJgB4BsTpHenwedC8Q27KanU/1Sqa6rAI7oh84oSaa', -- Hash da senha 'password321'
    NOW(),
    NOW()
);

-- 2. Obter o ID do usuário recém-criado e atribuir role Master
SET @user_id = LAST_INSERT_ID();
SET @master_role_id = (SELECT id FROM roles WHERE name = 'Master' LIMIT 1);

-- 3. Inserir na tabela model_has_roles (Spatie Permission)
INSERT INTO model_has_roles (role_id, model_type, model_id)
VALUES (@master_role_id, 'App\\Models\\User', @user_id);

-- Verificar se foi criado corretamente
SELECT 
    u.id,
    u.name,
    u.email,
    r.name as role_name
FROM users u
LEFT JOIN model_has_roles mhr ON mhr.model_id = u.id AND mhr.model_type = 'App\\Models\\User'
LEFT JOIN roles r ON r.id = mhr.role_id
WHERE u.email = 'lais.felix@talentosconsultoria.com.br';