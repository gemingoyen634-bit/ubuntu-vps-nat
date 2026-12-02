
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    openssh-server \
    sudo \
    curl \
    wget \
    nano \
    git \
    python3 \
    python3-pip \
    nodejs \
    npm \
    && useradd -m -s /bin/bash Myvpsnat \
    && mkdir -p /run/sshd \
    && printf '\nPasswordAuthentication yes\n' >> /etc/ssh/sshd_config \
    && printf '\nPermitRootLogin no\n' >> /etc/ssh/sshd_config \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 22

CMD ["/bin/bash", "-lc", "test -n \"$SSH_PASSWORD\" || exit 1; echo \"Myvpsnat:$SSH_PASSWORD\" | chpasswd; ssh-keygen -A; exec /usr/sbin/sshd -D -e"]
