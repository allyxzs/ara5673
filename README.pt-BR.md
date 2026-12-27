# Guia de Segurança Infantil em Casa · ARA 5673

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5673/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5673/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Guia de Segurança Infantil em Casa logo">

**Guia interativo de segurança infantil em casa com orientações educativas, mitos e verdades e perguntas frequentes.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Guia interativo de segurança infantil em casa com orientações educativas, mitos e verdades e perguntas frequentes. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Ensine o primeiro passo seguro, não o manual inteiro: quem chega aprende ensaiando uma rotina bem feita, com o guia aberto e o número local de emergência visível.
- Segurança infantil em casa se enxerga da altura do joelho: remédios e produtos de limpeza trancados no alto, fios fora de alcance e objetos pequenos tratados como o risco que são.
- Progresso é informação, não pressão: uma semana de segurança mais lenta é dado para o plano, e ensaiar com calma vem antes da pressa para o prazo. Em emergência, ligue primeiro para o número local de emergência.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre sua casa, rotinas, saúde ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:56730> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Temas a aprender (checagens de segurança infantil)** = `20.0`
- **Temas já cobertos** = `5.0`
- **Temas por semana** = `1.0`
- **Semanas de estudo** = `10.0`

Saídas:

- **Temas restantes**: `15.0`
- **Necessário por semana**: `1.5`
- **Projeção de cobertos**: `15.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara5673 demo
Child Safety at Home Guide
{"agent": "ara5673", "name": "Child Safety at Home Guide", "inputs": [20.0, 5.0, 1.0, 10.0], "result": [15.0, 1.5, 15.0, 25.0]}
$ ./bin/ara5673 calculate 20.0 5.0 1.0 10.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara5673","port":56730}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Sua casa, rotinas e notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho. Ensina só prevenção e preparo e não substitui serviços de emergência nem profissionais qualificados. Em emergência, ligue primeiro para o número local de emergência. Segurança infantil em casa se enxerga da altura do joelho: remédios e produtos de limpeza trancados no alto, fios fora de alcance e objetos pequenos tratados como o risco que são.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (56xx · Segurança & Primeiros Socorros, educativo).
