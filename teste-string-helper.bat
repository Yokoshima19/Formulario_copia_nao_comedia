@echo off
echo ========================================
echo TESTE DO STRING HELPER
echo ========================================
echo.

echo Testando limpeza de formatacao...
php artisan tinker --execute="
echo 'Teste 1 - CPF formatado:';
echo 'Entrada: 123.456.789-02';
echo 'Saida: ' . App\Helpers\StringHelper::onlyNumbers('123.456.789-02');
echo '';

echo 'Teste 2 - RG formatado:';
echo 'Entrada: 12.345.678-9';
echo 'Saida: ' . App\Helpers\StringHelper::onlyNumbers('12.345.678-9');
echo '';

echo 'Teste 3 - Caracteres especiais:';
echo 'Entrada: 123,456.789-02/34*56º78ª90';
echo 'Saida: ' . App\Helpers\StringHelper::onlyNumbers('123,456.789-02/34*56º78ª90');
echo '';

echo 'Teste 4 - String vazia:';
echo 'Entrada: (vazio)';
echo 'Saida: [' . App\Helpers\StringHelper::onlyNumbers('') . ']';
echo '';

echo 'Teste 5 - Null:';
echo 'Entrada: null';
echo 'Saida: [' . App\Helpers\StringHelper::onlyNumbers(null) . ']';
"

echo.
echo Testando ultimo colaborador cadastrado...
php artisan test:user-creation

echo.
echo ========================================
echo TESTE CONCLUIDO
echo ========================================
pause