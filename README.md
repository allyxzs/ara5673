# Child Safety at Home Guide · ARA 5673

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5673/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5673/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Child Safety at Home Guide logo">

**Interactive child safety at home guide with educational guidance, myths and truths and FAQs.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Interactive child safety at home guide with educational guidance, myths and truths and FAQs. The demo is offline and deterministic: same input, same output, every time.

- Teach the first safe step, not the whole manual: beginners learn by rehearsing one routine well, with the guide open and the local emergency number visible.
- Child safety at home is seen from knee height: medicines and cleaners locked high, cords out of reach, and small objects treated as the hazards they are.
- Progress is information, not pressure: a slower safety week is data for the plan, and rehearsing calmly comes before speed to the deadline. In an emergency, call your local emergency number first.
- Everything stays on this device: export a local JSON backup you control; nothing about your home, routines, health or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:56730> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Topics to learn (child safety checks at home)** = `20.0`
- **Topics already covered** = `5.0`
- **Topics per week** = `1.0`
- **Weeks of study** = `10.0`

Outputs:

- **Topics left**: `15.0`
- **Needed per week**: `1.5`
- **Projected covered**: `15.0`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara5673 demo
Child Safety at Home Guide
{"agent": "ara5673", "name": "Child Safety at Home Guide", "inputs": [20.0, 5.0, 1.0, 10.0], "result": [15.0, 1.5, 15.0, 25.0]}
$ ./bin/ara5673 calculate 20.0 5.0 1.0 10.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara5673","port":56730}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your home, routines and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. It teaches prevention and preparedness only and does not replace emergency services or qualified professionals. In an emergency, call your local emergency number first. Child safety at home is seen from knee height: medicines and cleaners locked high, cords out of reach, and small objects treated as the hazards they are.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (56xx · Safety & First Aid, educational).
