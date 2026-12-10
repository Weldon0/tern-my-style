# tern-my-style (`z-my-style`)

A clean, update-safe **Tern** terminal style & icon plugin with macOS / Arc-inspired flat pastel cards, real AI agent brand logos, and 16×16 pixel-art running animations.

## Features

- **5-Color Pastel Flat Cards**: Harmonious 5-color cycle (Teal, Indigo, Amber, Violet, Rose) for Tern's left sidebar session groups and Overseer cards, with full Light & Dark mode support (`light-dark()`).
- **Single-Line Session Headers**: Fixes long session titles wrapping and overlapping tab rows in the left vertical sidebar.
- **Real Agent Brand Logos**: Replaces default program tiles with real provider marks for `agy` (Antigravity), `codex` (OpenAI), `claude` (Anthropic), `gemini`, and `copilot`.
- **16×16 Brand Pixel-Art Animations**: Bespoke 4-frame crisp pixel mascot animations for Claude (Clawd), Codex, Antigravity, Gemini, and default/omp when working, plus a subtle breathing card effect.
- **Update-Safe**: Named `z-my-style` so its CSS loads last and is never overwritten when updating Tern or other plugins.

## Install

```sh
tern plugin install github.com/Weldon0/tern-my-style
```

## Update

```sh
tern plugin install github.com/Weldon0/tern-my-style --force
```

> If you encounter an HTTP/2 error when cloning from GitHub, prefix the command with:
> `GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=http.version GIT_CONFIG_VALUE_0=HTTP/1.1`

## Uninstall

```sh
tern plugin remove z-my-style
```
