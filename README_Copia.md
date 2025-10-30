## Requisitos

* PHP 8.3 ou superior
* Composer
* Node.js 22 ou superior

## Como rodar o projeto baixado

Duplicar o arquivo ".env.example" e renomear para ".env". <br>

Instalar as dependências do PHP
```
composer install
```

Gerar a chave para o arquivo .env.
```
php artisan key:generate
```
Antes de exeutar as migrations:
Edite o arquivo AppServiceProvider.php
```
nano app/Providers/AppServiceProvider.php
```
Adicione no início do arquivo (logo após <?php)
```
use Illuminate\Support\Facades\Schema;
```
Modifique o método boot() para definir o tamanho padrão das strings:
```
public function boot()
{
    Schema::defaultStringLength(191); // Adicione esta linha
}
```
Executar as migrations
```
php artisan migrate
```
Iniciar o projeto criado com Laravel
```
php artisan serve
```