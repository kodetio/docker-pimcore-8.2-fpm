FROM pimcore/pimcore:PHP8.2-fpm

LABEL org.opencontainers.image.authors="hello@kodet.io"
LABEL org.opencontainers.image.vendor="kodet.io"

# we have to replace the mirrors with archive ones (the distro is not the newest
RUN sed -i '/bullseye-backports/d' /etc/apt/sources.list \
    && find /etc/apt/sources.list.d/ -type f -exec sed -i '/bullseye-backports/d' {} + \
    && apt-get update

# Install dependencies for AMQP extension
RUN apt-get -y install autoconf make librabbitmq-dev libssl-dev build-essential

# Install AMQP extension via PECL
RUN pecl install amqp

# Manually enable the extension by creating the configuration file
RUN echo "extension=amqp.so" > /usr/local/etc/php/conf.d/20-amqp.ini

# Verify the extension is loaded
RUN php -m | grep amqp

# Clean up build dependencies to reduce image size
RUN apt-get remove -y autoconf make build-essential \
    && apt-get autoremove -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

CMD ["php-fpm"]
