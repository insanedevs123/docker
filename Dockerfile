FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Basic tools + tmate + tiny web server
RUN apt update && apt install -y \
    tmate \
    curl \
    ca-certificates \
    python3 \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Startup script copy
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 6080

CMD ["/start.sh"]