@echo off
echo Diagnostico do Sistema de Admissao
echo ===================================
echo.

echo 1. Verificando perfil Funcionario...
php artisan tinker --execute="echo 'Perfil Funcionario existe: ' . (Spatie\Permission\Models\Role::where('name', 'Funcionario')->exists() ? 'SIM' : 'NAO') . PHP_EOL;"

echo.
echo 2. Verificando emails de notificacao cadastrados...
php artisan tinker --execute="echo 'Emails admissao: ' . App\Models\NotificationEmail::where('type', 'admissao')->where('active', true)->count() . PHP_EOL;"

echo.
echo 3. Verificando colaboradores sem usuario...
php artisan tinker --execute="echo 'Colaboradores sem usuario: ' . App\Models\Employee::whereNull('user_id')->count() . PHP_EOL;"

echo.
echo 4. Verificando configuracao de email...
php artisan tinker --execute="echo 'Mail driver: ' . config('mail.default') . PHP_EOL; echo 'Mail host: ' . config('mail.mailers.smtp.host') . PHP_EOL;"

echo.
echo 5. Testando logs de admissao...
echo Verificar arquivo: storage/logs/admissoes.log

echo.
echo 6. Corrigir colaboradores sem usuario? (S/N)
set /p resposta=
if /i "%resposta%"=="S" (
    echo Executando correcao...
    php artisan fix:employee-users
)

echo.
echo 7. Executar seeders de permissao? (S/N)
set /p resposta2=
if /i "%resposta2%"=="S" (
    echo Executando seeders...
    php artisan db:seed --class=PermissionsSeeder
    php artisan permission:cache-reset
)

echo.
echo 8. Testar criacao de usuario para ultimo colaborador? (S/N)
set /p resposta3=
if /i "%resposta3%"=="S" (
    echo Testando criacao de usuario...
    php artisan test:user-creation
)

echo.
echo 9. Ver logs de admissao? (S/N)
set /p resposta4=
if /i "%resposta4%"=="S" (
    echo Ultimas 20 linhas do log:
    powershell "Get-Content storage\logs\admissoes.log -Tail 20"
)

pause