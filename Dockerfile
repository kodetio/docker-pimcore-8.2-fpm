FROM pimcore/pimcore:PHP8.2-fpm

LABEL org.opencontainers.image.authors="hello@kodet.io"
LABEL org.opencontainers.image.vendor="kodet.io"

# we have to replace the mirrors with archive ones (the distro is not the newest
RUN sed -i '/bullseye-backports/d' /etc/apt/sources.list \
    && find /etc/apt/sources.list.d/ -type f -exec sed -i '/bullseye-backports/d' {} + \
    && apt-get update

RUN apt-get -y install autoconf
RUN apt-get update \
    && apt-get install -y librabbitmq-dev libssl-dev build-essential
