FROM php:8.2-apache

# Install required extensions
RUN docker-php-ext-install pdo pdo_mysql && \
    docker-php-ext-enable pdo_mysql

# Enable Apache modules
RUN a2enmod rewrite headers

# Set working directory
WORKDIR /var/www/html

# Copy application files
COPY . /var/www/html/

# Set permissions for data files
RUN touch /var/www/html/users.json && \
    touch /var/www/html/error.log && \
    chmod 666 /var/www/html/users.json && \
    chmod 666 /var/www/html/error.log && \
    chown -R www-data:www-data /var/www/html

# Configure Apache
COPY apache-config.conf /etc/apache2/sites-available/000-default.conf

EXPOSE 80

CMD ["apache2-foreground"]