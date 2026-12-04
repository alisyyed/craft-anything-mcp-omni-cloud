FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates nodejs npm unzip binutils && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://api.github.com/repos/storytold/craft-anything/releases/latest | grep -Eo 'https://[^"]*linux[^"]*(x86_64|amd64)[^"]*' | head -n 1 > /tmp/ca_url.txt || true
RUN if [ -s /tmp/ca_url.txt ]; then curl -fsSL "$(cat /tmp/ca_url.txt)" -o /tmp/ca_pkg && (tar -xf /tmp/ca_pkg -C /usr/local/bin/ || install -m 755 /tmp/ca_pkg /usr/local/bin/craft-anything-cli); fi || true
COPY . /app
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 craft_anything_mcp_cloud_launcher.py --port ${PORT:-8787}"]
