# 🩺 ARA 4147 · Cuidador · Salud preventiva de mascotas

[![CI](https://github.com/allyxzs/ara4147/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4147/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4147/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4147/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4147/)

## Acerca de
Agente de cuidado de mascotas local-first y trilingüe para **Salud preventiva de mascotas** en el rol de **Cuidador**. Cuidado diario: lista, observaciones y señales de atención.

- 🩺 Calendario de vacunas
- 🩺 Prevención de parásitos
- 🩺 Revisar los dientes
- 🩺 Consulta anual

## Captura
![ARA 4147 screenshot](docs/screenshot.png)

## Demostración
![ARA 4147 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos de la mascota y del tutor quedan en tu navegador (localStorage), sin cuentas y sin rastreo. El contenido de salud es educativo y no reemplaza al veterinario.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4147.cr` with specs in `spec/ara4147_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
