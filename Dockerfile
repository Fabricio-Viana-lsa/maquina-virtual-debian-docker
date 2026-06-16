FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive \
    USER=debian \
    HOME=/home/debian \
    DISPLAY=:1 \
    VNC_PORT=5901 \
    NOVNC_PORT=6080 \
    VNC_RESOLUTION=1280x800 \
    VNC_COL_DEPTH=24

# Desktop, servidor VNC, noVNC e utilitarios basicos
RUN apt-get update && apt-get install -y --no-install-recommends \
        xfce4 \
        xfce4-terminal \
        dbus-x11 \
        tigervnc-standalone-server \
        tigervnc-common \
        tigervnc-tools \
        novnc \
        websockify \
        supervisor \
        sudo \
        nano \
        curl \
        wget \
        ca-certificates \
        net-tools \
        firefox-esr \
        fonts-dejavu \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Usuario nao-root com sudo
RUN useradd -m -s /bin/bash ${USER} \
    && echo "${USER}:debian" | chpasswd \
    && adduser ${USER} sudo \
    && echo "${USER} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Senha padrao do VNC: "debian"
RUN mkdir -p ${HOME}/.vnc \
    && echo "debian" | tigervncpasswd -f > ${HOME}/.vnc/passwd \
    && chmod 600 ${HOME}/.vnc/passwd \
    && chown -R ${USER}:${USER} ${HOME}/.vnc

COPY xstartup ${HOME}/.vnc/xstartup
RUN chmod +x ${HOME}/.vnc/xstartup && chown ${USER}:${USER} ${HOME}/.vnc/xstartup

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Pagina inicial do noVNC + diretorio de logs do supervisor
RUN ln -sf /usr/share/novnc/vnc.html /usr/share/novnc/index.html \
    && mkdir -p /var/log/supervisor

EXPOSE 5901 6080

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
