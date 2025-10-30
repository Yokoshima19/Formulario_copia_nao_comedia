# Formularios - Ambiente Laravel com Docker

## Requisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado no Windows
- Git instalado (opcional, para clonar o projeto)

## Passo a Passo para Executar

1. **Clone o projeto ou copie os arquivos para o computador**
   ```sh
   git clone https://seu-repositorio.git
   cd formularios
   ```

2. **Verifique os arquivos principais**
   - `docker-compose.yml`
   - `Dockerfile`
   - `.env`
   - `package.json`
   - Demais arquivos do projeto

3. **Configure o arquivo `.env`**
   - Certifique-se de que as variáveis de banco estão assim:
     ```
     DB_CONNECTION=mysql
     DB_HOST=db
     DB_PORT=3306
     DB_DATABASE=laravel
     DB_USERNAME=laravel
     DB_PASSWORD=secret
     APP_ENV=production
     ```

4. **Inicie os containers Docker**
   Abra o terminal (PowerShell ou CMD) na pasta do projeto e execute:
   ```sh
   docker compose up -d --build
   ```

5. **Instale as dependências PHP**
   ```sh
   docker exec -it laravel_app bash
   composer install
   exit
   ```

6. **Instale as dependências Node.js**
   ```sh
   docker exec -it node_app bash
   npm install
   npm run build
   exit
   ```

7. **Configure o Laravel**
   ```sh
   docker exec -it laravel_app bash
   php artisan key:generate
   php artisan migrate
   php artisan config:clear
   exit
   ```

8. **Acesse a aplicação**
   - Abra o navegador e acesse: [http://localhost:8000](http://localhost:8000)

## Comandos úteis

- **Parar a aplicação:**
  ```sh
  docker compose down
  ```

- **Verificar containers rodando:**
  ```sh
  docker ps
  ```

## Observações

- Certifique-se de que as portas 8000 (Laravel) e 3306 (MySQL) estão livres.
- Se usar Tailwind/daisyUI, sempre rode `npm install` e `npm run build` após atualizar dependências.
- Os dados do banco ficam salvos no volume Docker, não são apagados ao parar os containers.
- Para ambiente de produção, mantenha `APP_ENV=production` no `.env`.

---

Pronto! Qualquer pessoa pode rodar o projeto