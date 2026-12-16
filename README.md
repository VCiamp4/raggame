# EL CRIMEN CASI PERFECTO

Detective en primera persona con estética PSX, hecho en **Godot 4.7**, cuyos NPCs
conversan mediante un backend de **LLM + RAG** (Python / FastAPI).

Recorrés una escena de crimen, examinás objetos e interrogás a los sospechosos
escribiendo en texto libre. Cada personaje responde según lo que sabe, y sus
conocimientos se desbloquean a medida que descubrís pistas. Al final tenés que
acusar al culpable.

> Adaptación del relato *"Un crimen casi perfecto"*. Doña Stevens aparece muerta
> por envenenamiento y hay cuatro sospechosos: Pablo, Esteban, Juan y la criada.

---

## Descargar y jugar

Las versiones jugables se publican en
**[GitHub Releases](https://github.com/VCiamp4/raggame/releases/latest)**.
La guía paso a paso está en la
**[página de instalación](https://vciamp4.github.io/raggame/)** (fuente en
`docs/index.html`).

| Plataforma | Archivo |
| ---------- | ------- |
| Linux (x86_64) | `raggame-linux.tar.gz` |
| Windows (x86_64) | `raggame-windows.zip` |

Cada paquete es autocontenido: **no necesitás instalar Python ni Godot**.
El lanzador (`raggame.sh` / `raggame.bat`) se encarga del resto la primera vez.

### Requisitos

- Linux o Windows de 64 bits.
- Varios GB de disco libres para los modelos del LLM.
- Internet en la primera ejecución (para descargar los modelos).
- [Ollama](https://ollama.com/download): el lanzador lo instala si falta.
- GPU recomendada (también funciona en CPU, más lento).

### Linux

```bash
tar -xzf raggame-linux.tar.gz -C raggame
cd raggame
chmod +x raggame.sh
./raggame.sh
```

### Windows

1. Extraé `raggame-windows.zip`.
2. Ejecutá `raggame.bat`.
3. Si SmartScreen avisa, elegí **Más información → Ejecutar de todos modos**.

> No muevas el lanzador fuera de su carpeta: espera encontrar `backend/` y
> `game/` al lado.

### Primera ejecución

El lanzador pregunta cómo ejecutar el modelo:

| Opción | Chat | Embeddings | Cuándo |
| ------ | ---- | ---------- | ------ |
| `1` API key (OpenAI) | En la nube (`gpt-6-luna`) | Locales (Ollama) | Tenés clave y querés respuestas rápidas sin GPU |
| `2` Local (Ollama) | Local (`gemma4:e4b`) | Locales (Ollama) | Preferís que nada salga de tu equipo |

En ambos modos se instala **Ollama + `qwen3-embedding:4b`**, porque la
recuperación de contexto siempre corre localmente. Los modelos se descargan una
sola vez.

La configuración queda en `~/.config/raggame/config.env` (Linux) o
`%APPDATA%\raggame\config.env` (Windows). El log del backend, en
`~/.config/raggame/backend.log` (Linux).

---

## Cómo se juega

- **W A S D** para moverte y **ratón** para mirar.
- **E** para examinar objetos y hablar con los NPCs.
- El chat acepta preguntas en texto libre: cada NPC responde con lo que sabe.
- La **Libreta** guarda las pistas descubiertas; **Pistas** te orienta según la
  dificultad (Fácil / Medio / Difícil).
- Con pruebas suficientes habilitás **Acusar** y elegís a un sospechoso.

El mapa conecta cuatro locaciones (comisaría, laboratorio, oficina y
departamento); cada una tiene su NPC. La partida empieza en el mapa después de
la introducción.

---

## Ejecutar desde el código fuente

Requisitos: **Python 3.12**, **Godot 4.7** y **Ollama** (local o vía Docker).

> **Assets de terceros:** el repositorio no versiona los packs de terceros que
> no permiten redistribución. Un clone limpio abre el proyecto y el menú, pero
> las escenas del juego necesitan copiar esos assets en `game/assets/` (los
> releases jugables ya los incluyen). Ver [`ASSETS_SETUP.md`](ASSETS_SETUP.md)
> y ejecutar `./check_assets.sh` para ver qué falta.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r backend/requirements.txt

# Ollama con los modelos (Docker)
docker compose up -d
docker compose exec npc-ollama ollama pull qwen3-embedding:4b
docker compose exec npc-ollama ollama pull gemma4:e4b
```

Después, desde la raíz del repositorio:

```bash
# backend + Ollama + índice (recomendado)
./run_backend.sh

# en otra terminal
godot --path game
```

El backend queda en `127.0.0.1:8000`; el cliente del juego siempre se conecta
ahí. Para configuración, proveedores y equivalentes manuales, ver
[`RUNNING.md`](RUNNING.md).

---

## Estructura del repositorio

| Directorio | Rol |
| ---------- | --- |
| `game/` | Proyecto Godot 4.7 (cliente jugable) |
| `backend/` | FastAPI: recuperación RAG + streaming del LLM |
| `story/` | Guion, personas de los NPCs y corpus de recuperación |
| `benchmarks/` | Benchmarks de retrieval y diálogo |
| `packaging/` | Build de distribución (PyInstaller + export de Godot) |
| `docs/` | Página de instalación (GitHub Pages) |

Docs de referencia: [`RUNNING.md`](RUNNING.md) (desarrollo local),
[`DISTRIBUTION.md`](DISTRIBUTION.md) (build y entrega) y
[`AGENTS.md`](AGENTS.md) (guía técnica del repositorio).

---

## Cómo funciona el backend (resumen)

1. `POST /dialogue_stream` recibe `{npc_id, player_input, session_id}`.
2. Se recuperan chunks del corpus filtrando por NPC y por hechos ya descubiertos
   (gating por `necessary_facts` / `sufficient_facts`).
3. El jugador se embebe con Ollama y se rankean los chunks por similitud.
4. El proveedor de chat (Ollama u OpenAI) genera la respuesta en streaming.
5. Un hecho nuevo se anuncia en el header `X-Focus-Fact`; solo se guarda si la
   respuesta efectivamente lo menciona.
6. `GET /notebook/{session_id}` y `GET /hint/{session_id}` exponen pistas e
   ideas para la libreta.

**Estado en memoria:** historial y hechos descubiertos viven en RAM. Se pierden
al reiniciar el backend y no soporta múltiples workers.

---

## Benchmarks

- **Retrieval:** 195 casos (161 positivos, 34 negativos) con métricas Hit@1,
  Hit@3, MRR y barrido de umbral.
- **Diálogo:** 6 conversaciones / 28 turnos con retrieval real y chat en vivo.

```bash
python benchmarks/retrieval/scripts/run_retrieval.py
python benchmarks/retrieval/scripts/report_retrieval.py

python benchmarks/dialogue/scripts/run_dialogue.py
python benchmarks/dialogue/scripts/report_dialogue.py
```

Los detalles y requisitos están en [`AGENTS.md`](AGENTS.md#6-benchmarks).

---

## Distribución (build)

Los paquetes se generan con `packaging/`:

```bash
OLLAMA_URL=http://localhost:11434 bash packaging/build_all.sh
```

Esto congela el backend (PyInstaller), exporta el juego para Linux y Windows y
arma `dist/linux` y `dist/windows`. Luego se archivan:

```bash
tar -czf raggame-linux.tar.gz -C dist/linux .
zip  -r raggame-windows.zip dist/windows
```

> **Nota sobre Windows:** el backend congelado (`raggame-backend.exe`) debe
> compilarse **en Windows**; el build de Linux solo produce un binario Linux. El
> resto del paquete Windows (el `ragame.exe` y el lanzador) sí se genera por
> export cruzado. Ver [`DISTRIBUTION.md`](DISTRIBUTION.md#building-the-windows-package).

Si cambiás `story/` o el modelo de embeddings, borrá `backend/rag/embeddings.npz`,
reconstruilo y volvé a empaquetar: el índice queda embebido en el backend.

Los artefactos de build (`dist/`, `build/`, `.build-venv/`, `*.tar.gz`) no se
versionan.

---

## Licencia

- **Código:** MIT (ver [`LICENSE`](LICENSE)).
- **Assets y contenido propios:** CC BY 4.0 (ver [`ASSETS_LICENSE.md`](ASSETS_LICENSE.md)).
- **Assets de terceros:** conservan su licencia original; algunos packs
  descargados solo permiten usarlos dentro del juego y **no** su redistribución
  como archivos. Ver [`THIRD_PARTY_ASSETS.md`](THIRD_PARTY_ASSETS.md) para el
  detalle y las rutas que no deben estar en el repositorio público.
- La obra original es *"Un crimen casi perfecto"* de Roberto Arlt, en dominio
  público.

---

## Limitaciones conocidas

- Estado del backend solo en memoria (sin base de datos ni persistencia).
- Sin tests automatizados ni CI; la validación son los benchmarks.
- Los chunks y sus reglas de gating se editan a mano.
- No hay demo web: el backend necesita un LLM y Ollama en ejecución.
