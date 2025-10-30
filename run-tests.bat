@echo off
echo ========================================
echo    EXECUTANDO TESTES DO FORMULARIO
echo ========================================
echo.

echo [1/4] Executando testes unitarios...
php artisan test tests/Unit --stop-on-failure

echo.
echo [2/4] Executando testes de feature...
php artisan test tests/Feature --stop-on-failure

echo.
echo [3/4] Executando todos os testes com cobertura...
php artisan test --coverage-text

echo.
echo [4/4] Gerando relatorio HTML de cobertura...
php artisan test --coverage-html=storage/app/coverage-report

echo.
echo ========================================
echo    TESTES CONCLUIDOS!
echo ========================================
echo Relatorio de cobertura salvo em: storage/app/coverage-report/index.html
pause