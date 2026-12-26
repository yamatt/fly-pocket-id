FROM ghcr.io/pocket-id/pocket-id:v3.4.0@sha256:a8ea109244b62dec1384f70715ba6a9b1a3a155f86c6bcf8792a08915f85611d AS pocket-id
FROM litestream/litestream:0.5.21-scratch@sha256:1d27972093a7f6c0f2ca2f0af051b22520f8dcc7322cc84014776a3d0cdb9575 AS litestream

FROM gcr.io/distroless/static@sha256:4c2cd1dee442c9a99924a378c7c126fac8fef14771579ef567c3f2bdd7a5122a

WORKDIR /app

COPY --from=pocket-id --chown=1000:1000 /app /app
COPY --from=litestream /usr/local/bin/litestream /usr/local/bin/litestream

# Stick to UID 1000 to match your Fly volume permissions perfectly
USER 1000

# Let Litestream supervise the Pocket ID binary
ENTRYPOINT ["litestream", "replicate"]