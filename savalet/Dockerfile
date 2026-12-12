# The release binary as is, checked against its published checksum: savalet
# is the service under test, not something this lab builds.
FROM debian:trixie-slim
ADD --checksum=sha256:f867ea6695ed95b2b669fcd67c43afc742089e96204a5ad755d93a7020c9d6f9 \
    https://github.com/zinrai/savalet/releases/download/v0.3.0/savalet_0.3.0_linux_amd64 /usr/local/bin/savalet
# procps for uptime: savalet refuses to start while an action's argv[0] is
# missing, and the slim image does not have it.
RUN chmod 0755 /usr/local/bin/savalet \
 && apt-get update && apt-get install -y --no-install-recommends procps \
 && rm -rf /var/lib/apt/lists/*
ENTRYPOINT ["/usr/local/bin/savalet", "run", "-config", "/etc/savalet/savalet.yaml"]
