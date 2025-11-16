FROM ubuntu:22.04

RUN apt update && apt install -y openssh-server sudo python3
RUN mkdir /var/run/sshd

# Crear usuario ansible y darle permisos sudo
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd && \
    usermod -aG sudo ansible

# Permitir sudo SIN contraseña y sin requerir tty
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers && \
    echo "Defaults:ansible !requiretty" >> /etc/sudoers

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
