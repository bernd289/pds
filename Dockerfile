FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33 AS build

WORKDIR /app

ADD --chmod=755 https://github.com/DataDog/supply-chain-firewall/releases/latest/download/scfw-linux-amd64 /usr/local/bin/scfw
ENV SCFW_PROXY_ENABLED=1
RUN apk add --no-cache gcompat \
 && scfw run --error-on-block -- npm i -g pnpm@12

COPY ./service ./

RUN scfw run --error-on-block -- pnpm install --prod --no-optional --frozen-lockfile \
 && find /app/node_modules/.pnpm -path '*/better-sqlite3/prebuilds/*.node' ! -name "linuxmusl-$(node -p 'process.arch').node" -delete

FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33 AS run

WORKDIR /app
COPY --chown=node:node --from=build /app /app
USER node:node

EXPOSE 3000

ENV NODE_ENV=production \
    PDS_PORT=3000

HEALTHCHECK --interval=30s --timeout=30s --start-period=30s --retries=3 \
    CMD ["node", "-e", "require('http').get('http://localhost:3000/xrpc/_health', (res) => process.exit(res.statusCode === 200 ? 0 : 1)).on('error', () => process.exit(1))"]

CMD ["node", "index.ts"]

LABEL org.opencontainers.image.source=https://github.com/bernd289/pds \
      org.opencontainers.image.description="AT Protocol PDS" \
      org.opencontainers.image.licenses=MIT
