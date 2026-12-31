# Lightweight NGINX + FancyIndex image built from Alpine's official packages.
#
# We build from alpine:latest (not nginx:alpine) and install both nginx and
# nginx-mod-http-fancyindex from the SAME Alpine repository. That guarantees the
# nginx binary and the fancyindex module always match, avoiding the ABI
# version-mismatch crashes that plague images that graft the module onto a
# prebuilt nginx image.
#
# To rebuild against the latest upstream nginx each week, the CI pipeline runs
# the build with `pull: true` and `no-cache: true` against this unpinned base.

FROM alpine:latest

# Install matching nginx + fancyindex, set up standard dirs, log to stdout/stderr
RUN apk add --no-cache nginx nginx-mod-http-fancyindex \
    && mkdir -p /run/nginx /etc/nginx/conf.d /usr/share/nginx/html \
    && ln -sf /dev/stdout /var/log/nginx/access.log \
    && ln -sf /dev/stderr /var/log/nginx/error.log

COPY nginx.conf /etc/nginx/nginx.conf
COPY default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

STOPSIGNAL SIGTERM

CMD ["nginx", "-g", "daemon off;"]
