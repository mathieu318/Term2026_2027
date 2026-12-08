
FROM mcr.microsoft.com/devcontainers/base:bookworm

ENV DEBIAN_FRONTEND=noninteractive

# Install PostgreSQL, Python and other utilities
RUN apt-get update && apt-get install -y --no-install-recommends \
    postgresql \
    postgresql-contrib \
    git-lfs \
    asciinema \
    python3 \
    python3-venv \
    python3-pip \
    python3-tk \
    xvfb \
    x11vnc \
    xterm \
    && rm -rf /var/lib/apt/lists/*

# Allow vscode to execute sudo without a password
RUN echo "vscode ALL=(ALL) NOPASSWD:ALL" \
    > /etc/sudoers.d/vscode \
    && chmod 0440 /etc/sudoers.d/vscode

# Configure PostgreSQL local authentication
RUN sed -i \
    -e 's/local[[:space:]]*all[[:space:]]*postgres[[:space:]]*peer/local all postgres trust/' \
    -e 's/local[[:space:]]*all[[:space:]]*all[[:space:]]*peer/local all all trust/' \
    -e 's/127\.0\.0\.1\/32[[:space:]]*scram-sha-256/127.0.0.1\/32 trust/' \
    /etc/postgresql/*/main/pg_hba.conf
