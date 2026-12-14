# Auditoría de seguridad · Autoescuela Faro

**Auditor/a:** ✍️ tu nombre
**Autorización:** firmada por la gerencia de la Autoescuela Faro el 11/1/2027.
**Alcance:** la red de servidores, solo dos máquinas: la web (10.80.1.10) y el servidor de datos (10.80.1.20).
Caja gris: se sabe qué máquinas hay, pero no cómo están configuradas. Sin tirar servicios, sin borrar ni cambiar nada.
La plataforma de teórica (balanceadores y nodos) **no** entra: se revisa aparte.

## Pruebas

Detrás de los dos puntos, **solo el dato**: sin la orden, sin la ruta y sin explicaciones.

- A2 · Fichero con datos de alumnos que se ve en la web: ✍️
- A2 · Contraseña del usuario profesor en la web: ✍️
- A2 · Versión del servicio que contesta sin contraseña en datos: ✍️

## Hallazgos

De más grave a menos (se ordenan moviendo filas enteras). La nota, con punto; la gravedad, con la palabra de su tramo.

| ID | Máquina | Qué pasa | CVSS | Gravedad |
|---|---|---|:-:|---|
| H1 | 10.80.1.10 | 👀 Nginx dice su versión en la cabecera Server (nginx/1.26.3): el atacante sabe qué fallos buscar | 5.3 | Media |
| H2 | | ✍️ | | |
| H3 | | ✍️ | | |
| H4 | | ✍️ | | |

## Recomendaciones

Una por hallazgo, en una línea: qué hay que cambiar.

- H1: 👀 `server_tokens off;` en Nginx.
- H2: ✍️
- H3: ✍️
- H4: ✍️

## El IDS que propongo

- Dónde: ✍️ (¿de red o de equipo? ¿qué vigilaría?)
- Cómo detecta: ✍️ (¿firmas o anomalías?)
- Qué hace: ✍️ (¿IDS o IPS? ¿qué arriesga la autoescuela con cada uno?)

## Resumen para la gerencia

✍️ Tres o cuatro frases sin palabras técnicas: qué es lo más grave, qué puede pasar y qué hay que hacer primero.
