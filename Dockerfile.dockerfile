FROM php:8.3-cli

# Instalar dependências
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    zip \
    unzip \
    git \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd pdo pdo_mysql zip \
    && rm -rf /var/lib/apt/lists/*

# Instalar Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Configurações PHP
RUN echo "upload_max_filesize = 300M" >> $PHP_INI_DIR/php.ini-development \
    && echo "post_max_size = 350M" >> $PHP_INI_DIR/php.ini-development \
    && cp $PHP_INI_DIR/php.ini-development $PHP_INI_DIR/php.ini

EXPOSE 8000

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
