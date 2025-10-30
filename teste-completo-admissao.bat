@echo off
echo ========================================
echo TESTE COMPLETO - SISTEMA DE ADMISSAO
echo ========================================
echo.

echo 1. Verificando estrutura do banco...
php artisan tinker --execute="
echo 'Tabela employees existe: ' . (Schema::hasTable('employees') ? 'SIM' : 'NAO') . PHP_EOL;
echo 'Coluna user_id existe: ' . (Schema::hasColumn('employees', 'user_id') ? 'SIM' : 'NAO') . PHP_EOL;
echo 'Tabela users existe: ' . (Schema::hasTable('users') ? 'SIM' : 'NAO') . PHP_EOL;
echo 'Tabela roles existe: ' . (Schema::hasTable('roles') ? 'SIM' : 'NAO') . PHP_EOL;
"

echo.
echo 2. Verificando dados...
php artisan tinker --execute="
echo 'Total colaboradores: ' . App\Models\Employee::count() . PHP_EOL;
echo 'Colaboradores sem usuario: ' . App\Models\Employee::whereNull('user_id')->count() . PHP_EOL;
echo 'Total usuarios: ' . App\Models\User::count() . PHP_EOL;
echo 'Role Funcionario existe: ' . (Spatie\Permission\Models\Role::where('name', 'Funcionario')->exists() ? 'SIM' : 'NAO') . PHP_EOL;
"

echo.
echo 3. Testando criacao de usuario...
php artisan test:user-creation

echo.
echo 4. Verificando logs...
if exist "storage\logs\admissoes.log" (
    echo Ultimas linhas do log de admissoes:
    powershell "Get-Content storage\logs\admissoes.log -Tail 10"
) else (
    echo Log de admissoes nao encontrado
)

echo.
echo 5. Executando correcoes...
php artisan db:seed --class=PermissionsSeeder
php artisan permission:cache-reset

echo.
echo ========================================
echo TESTE CONCLUIDO
echo ========================================
pause