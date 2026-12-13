# CHANGELOG

## 2026-12

### 2026-12-13 — T-001 — Autodocs v1.0.0

Что: скил `autodocs` (бывший `project-docs`), шаблоны четырёх файлов, `install.sh`
с `--force` и `--with-agents`, `AGENTS.snippet.md`, README на английском и русском,
MIT, проектные доки.
Зачем: агент должен вести документацию проекта без напоминаний, а установка должна
быть одной командой.
Файлы: `SKILL.md`, `references/templates.md`, `install.sh`, `AGENTS.snippet.md`,
`README.md`, `README.ru.md`, `LICENSE`, `.gitignore`, `docs/*`.
Проверка: `bash -n install.sh`; песочница установки, `--force`, `--with-agents`;
субагент создал четыре файла в чистом проекте; `gh repo view`; `gh release view v1.0.0`.
Release: https://github.com/Vlad175cm/autodocs/releases/tag/v1.0.0
