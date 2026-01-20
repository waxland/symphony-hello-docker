FROM php:8.4-cli-alpine

RUN apk add --no-cache \
    git \
    unzip \
    icu-dev \
    postgresql-dev \
    libzip-dev \
    && docker-php-ext-install intl zip pdo_pgsql

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

EXPOSE 8000

CMD ["sh", "-lc", "composer install && php -S 0.0.0.0:8000 -t public"]
