@echo off
echo Configurando perfis de acesso...
echo.

echo 1. Executando seeder de permissoes...
php artisan db:seed --class=PermissionsSeeder

echo.
echo 2. Limpando cache de permissoes...
php artisan permission:cache-reset

echo.
echo 3. Configuracao concluida!
echo.
echo PERFIL MASTER:
echo - Acesso TOTAL a todos os menus e rotas
echo.
echo PERFIL FUNCIONARIO:
echo - Dashboard (ver painel)
echo - Capacitacao Usuario
echo - Meu Perfil
echo.
pause