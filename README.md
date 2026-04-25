# LightOBS (OBS-like) em Godot + Bridges multi-linguagem

Projeto base em **GDScript** com arquitetura modular inspirada no OBS Studio, priorizando leveza.

## Objetivo
- Ter **um único `project.godot` funcional**.
- Cobrir os blocos de recursos que o OBS oferece, porém em versão inicial/esqueleto.
- Permitir expansão com outras linguagens via bridges:
  - `bridges/audio_dsp.py` (Python)
  - `bridges/encoder_bridge.rs` (Rust)
  - `bridges/native_capture.cpp` (C++)

## Estrutura
- `project.godot`: configuração principal.
- `scenes/Main.tscn`: cena de entrada.
- `scripts/core`: bootstrap e fachada principal.
- `scripts/modules`: módulos equivalentes aos sistemas centrais do OBS.
- `docs/FEATURE_MATRIX.md`: visão de paridade de funcionalidades.

## Como abrir
1. Abra este diretório no Godot 4.2+.
2. Execute a cena principal.
3. O app inicializa com perfil leve e módulos carregados.

## Observação
Este repositório entrega a base arquitetural completa para evolução, sem dependência de compilação de bibliotecas nativas neste estágio.
