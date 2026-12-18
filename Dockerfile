# The site's files, served by Caddy (see Caddyfile). Built by .github/workflows/image.yml on a version tag.
FROM caddy:2-alpine
ARG VERSION=dev
COPY Caddyfile /etc/caddy/Caddyfile
COPY . /srv
RUN rm -f /srv/Caddyfile /srv/Dockerfile /srv/.dockerignore && rm -rf /srv/.github
RUN printf '{"status":"ok","version":"%s"}' "$VERSION" > /srv/healthz.json
ENV PORT=8080
EXPOSE 8080
