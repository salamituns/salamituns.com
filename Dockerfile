FROM nginx/nginx-unprivileged:1.30.7-alpine@sha256:0c53a1f2890c3526bfd201440f0fd3970e5b78f80630f58284aad0d34b5ec7bd

# Upgrade Alpine OS packages at build time to apply available security fixes
# before the release vulnerability scan, then drop root.
USER root
RUN apk upgrade --no-cache

COPY nginx.conf /etc/nginx/nginx.conf

# Allowlist what gets served: top-level pages and assets plus the two asset folders.
# A blanket "COPY ." would also publish nginx.conf and anything else left in the repo.
COPY *.html *.css *.js *.txt *.xml *.png *.ico *.svg /usr/share/nginx/html/
COPY fonts/ /usr/share/nginx/html/fonts/
COPY images/ /usr/share/nginx/html/images/

USER 101
EXPOSE 8080
