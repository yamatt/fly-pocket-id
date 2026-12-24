# pocket-id v2.19.2
FROM ghcr.io/pocket-id/pocket-id@sha256:991ce5abd0f42214ae9f1d988860bcf86e3bdfec0abd9c6236fcba8e3719cba1 AS pocket-id
# litestream v0.5.17-scratch
FROM litestream/litestream@sha256:0ba1cdbb2d0be8876e27b1e646dc031309b7e3928e0ed91503ebaa73ff7e2c5d AS litestream

FROM gcr.io/distroless/static@sha256:4c2cd1dee442c9a99924a378c7c126fac8fef14771579ef567c3f2bdd7a5122a

WORKDIR /app

COPY --from=pocket-id --chown=1000:1000 /app /app
COPY --from=litestream /usr/local/bin/litestream /usr/local/bin/litestream

# Stick to UID 1000 to match your Fly volume permissions perfectly
USER 1000

# Let Litestream supervise the Pocket ID binary
ENTRYPOINT ["litestream", "replicate"]