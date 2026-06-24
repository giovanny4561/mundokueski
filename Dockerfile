FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY robots.txt /usr/share/nginx/html/robots.txt
# Cabecera anti-indexación a nivel servidor (refuerza el meta noindex)
RUN printf 'server_tokens off;\nadd_header X-Robots-Tag "noindex, nofollow, noarchive, nosnippet" always;\n' > /etc/nginx/conf.d/noindex.conf
EXPOSE 80
