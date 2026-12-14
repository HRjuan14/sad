# SAD · Práctica 3 · Autoescuela Faro: auditoría y alta disponibilidad

El escenario de la práctica: la red de la Autoescuela Faro, con trece máquinas en Docker. El enunciado está en la web
de SAD, en «🏋️ Practicar»; este fichero es solo un recordatorio.

## Las órdenes de cada día

Siempre **dentro de esta carpeta** (`p3-faro/`):

| Orden | Para qué |
|---|---|
| `docker compose up -d` | Arrancar el escenario (la primera vez construye las imágenes: unos minutos) |
| `docker compose ps` | Ver qué máquinas están en marcha |
| `docker compose exec web bash` | Entrar en una máquina (aquí, `web`). Se sale con `exit` |
| `docker compose restart proxy` | Volver a arrancar una máquina para que lea tu configuración |
| `docker compose logs proxy` | Ver qué ha dicho una máquina al arrancar (si algo no arranca, el error está aquí) |
| `docker compose stop siem` | Parar el SIEM cuando ya no lo uses: es lo que más memoria gasta |
| `docker compose down` | Pararlo todo. Lo que has escrito en tus carpetas se queda |

## Las máquinas

| Máquina | IP | Qué es | Tu carpeta dentro |
|---|---|---|---|
| `auditor` | 10.80.1.50 | Tu ordenador de auditoría (nmap, hydra, curl, redis-cli) | `auditoria/` → `/lab` |
| `web` | 198.18.80.10 · 10.80.1.10 | La web de la autoescuela | `incidente/` → `/evidencias` |
| `datos` | 10.80.1.20 | Expedientes y notas de los test | |
| `intruso` | 198.18.80.66 | Alguien de Internet: lanza el ataque (`ataque`) | |
| `siem` | 10.80.9.40 | Wazuh: lee los registros de la web | `siem/` → `/var/ossec/faro` |
| `proxy` | 10.80.0.2 · 198.18.80.2 | Squid: la salida a Internet de la oficina | `proxy/` → `/etc/squid/faro` |
| `secretaria` | 10.80.0.20 | El PC de Ana y Luis (`trafico` simula una mañana) | |
| `aula` | 10.80.0.30 | El PC del aula de teórica: no sabe que hay proxy | |
| `calle` | 198.18.80.80 | «Internet»: las webs de fuera y los alumnos desde casa | |
| `lb1`, `lb2` | 198.18.80.11 y .12 · 10.80.1.11 y .12 | Los balanceadores (HAProxy y Keepalived) | `balanceadores/` → `/etc/faro` |
| `test1`, `test2` | 10.80.1.31 y .32 | Los dos nodos de la plataforma de teórica | |

La plataforma de teórica se abre en `http://teorica.faro.test` (198.18.80.100), desde `calle`.

## Lo que escribes tú

Solo los ficheros de tus carpetas (`auditoria/`, `incidente/`, `siem/`, `proxy/` y `balanceadores/`), y siempre **en
tu ordenador**, con tu editor: las máquinas los ven por dentro. Lo marcado con 👀 ya está hecho; lo marcado con ✍️ es
tuyo. No cambies `compose.yaml`.

Si algo se lía del todo: `docker compose down -v` y `docker compose up -d` lo deja como el primer día (el ataque se
puede volver a lanzar). Tus ficheros no se tocan.
