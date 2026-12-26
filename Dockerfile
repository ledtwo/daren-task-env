FROM mysql:8.0-debian
ENV DEBIAN_FRONTEND=noninteractive TZ=Asia/Shanghai CHROMIUM_PATH=/usr/bin/chromium
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl gnupg git unzip tzdata python3 python3-pip chromium fonts-noto-cjk libatomic1 && curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && apt-get install -y --no-install-recommends nodejs && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && pip3 install --no-cache-dir --break-system-packages playwright && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/daren-deps
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY frontend/package.json frontend/package-lock.json ./frontend/
RUN cd frontend && npm ci --no-audit --no-fund
WORKDIR /app
ENTRYPOINT []
CMD ["bash"]
RUN sed -i '/skip-name-resolve/d' /etc/mysql/conf.d/docker.cnf
