# Packages the bundle, so run this first: bun build src/server.ts --target bun --outdir ./dist
FROM oven/bun:1.4.5-slim@sha256:b780593f3e10918cbdaec3d5a08d52224b9198069a65eb47812085c2ec007643

WORKDIR /app
COPY dist/server.js dist/server.js.map ./

ENV NODE_ENV=production \
    PORT=8080

EXPOSE 8080

# Run as non-root user (bun user is built into oven/bun images, UID 1000)
USER bun

CMD ["bun", "server.js"]
