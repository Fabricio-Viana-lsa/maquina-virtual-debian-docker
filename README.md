# Máquina Virtual Debian (Docker + Interface Gráfica)

Um container Docker que roda **Debian 12** com o desktop **XFCE**, acessível
pelo **navegador** (via noVNC) ou por um **cliente VNC** nativo. Funciona como
uma "máquina virtual" leve, sem precisar de um hypervisor.

## O que tem dentro

- Debian 12 (Bookworm)
- Desktop XFCE4 + terminal
- Firefox ESR
- Servidor VNC (TigerVNC) + noVNC (acesso pelo navegador)
- Usuário `debian` com `sudo` (senha: `debian`)

## Como usar

### Subir a máquina

```bash
docker compose up -d --build
```

A primeira build baixa o Debian e o desktop (~alguns minutos).

### Acessar pelo navegador

Abra: **http://localhost:6080/vnc.html**

- Clique em **Connect**
- Senha do VNC: `debian`

### Acessar por cliente VNC nativo (opcional)

Use Remmina, TigerVNC Viewer, etc., apontando para:

```
localhost:5901
```

Senha: `debian`

### Parar / remover

```bash
docker compose down          # para
docker compose down -v       # para e apaga o disco (/home/debian)
```

## Configuração

Variáveis no `docker-compose.yml`:

| Variável         | Padrão     | Descrição                          |
|------------------|------------|------------------------------------|
| `VNC_RESOLUTION` | `1280x800` | Resolução da tela                  |
| `VNC_COL_DEPTH`  | `24`       | Profundidade de cor (bits)         |

Os dados do usuário ficam no volume `vm-home` (montado em `/home/debian`),
então sobrevivem a reinícios do container.

## Senhas (troque em produção!)

- Usuário Linux: `debian` / `debian`
- VNC: `debian`

Para mudar a senha do VNC, edite a linha `vncpasswd` no `Dockerfile`.

## Aviso de segurança

As portas e senhas são para uso **local/desenvolvimento**. Não exponha as
portas `5901`/`6080` na internet sem TLS e senhas fortes.
