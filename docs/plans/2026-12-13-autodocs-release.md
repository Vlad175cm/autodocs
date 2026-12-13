# Autodocs — план упаковки и публикации

## 1. Понимание задачи

Упаковать готовый скил `project-docs` в отдельный проект `autodocs-dev`, переименовать
скил в `autodocs`, написать README на английском и русском от первого лица, добавить
`install.sh`, `AGENTS.snippet.md`, MIT-лицензию и проектные доки. Опубликовать публичный
репозиторий `Vlad175cm/autodocs` с тегом `v1.0.0` и GitHub Release.

Опросник: `docs/plans/2026-12-13-autodocs-questions.md`, 21 вопрос, 12 ключевых отвечены;
остальные приняты по дефолтам.

## 2. Критерии приёмки

- [ ] `~/projects/autodocs-dev/SKILL.md` существует, frontmatter `name: autodocs`.
- [ ] `references/templates.md` перенесён без потери содержимого.
- [ ] `README.md` (English) и `README.ru.md` (Russian) написаны от первого лица,
      подписаны Vladislav (@Vlad175cm), ссылаются друг на друга.
- [ ] `install.sh` ставит симлинк в `~/.config/opencode/skills/autodocs`, поддерживает
      `--force` и `--with-agents`, не правит `AGENTS.md` без флага.
- [ ] `AGENTS.snippet.md` содержит готовый блок с маркерами `autodocs:begin/end`.
- [ ] `LICENSE` — MIT, `Copyright (c) 2026 Vlad175cm`.
- [ ] `.gitignore` исключает мусор ОС и редакторов.
- [ ] `docs/PROJECT.md`, `TASKS.md`, `CHANGELOG.md`, `DECISIONS.md` заполнены фактами
      о проекте, без выдуманной истории.
- [ ] `~/.config/opencode/skills/autodocs` — симлинк на `~/projects/autodocs-dev`;
      старой папки `project-docs` нет.
- [ ] Глобальный `AGENTS.md` ссылается на `autodocs`, блок обёрнут маркерами, старые
      разделы не сломаны.
- [ ] `install.sh` проверен в песочнице: установка, конфликт, `--force`,
      `--with-agents`, повторный запуск.
- [ ] Субагент в чистом проекте после переименования создаёт четыре файла и пишет
      строку `Документация:`.
- [ ] Репозиторий `Vlad175cm/autodocs` публичный, `main` запушен, тег `v1.0.0` и
      Release опубликованы.
- [ ] `gh repo view` и `gh release view v1.0.0` показывают корректные данные.
- [ ] В репозитории нет сырых тестовых логов, локальных абсолютных путей и секретов.

## 3. Что НЕ входит

- CI (markdownlint, shellcheck, проверка секций `SKILL.md`).
- Тестовый стенд, протоколы прогонов и `check-green.sh` в репозитории.
- Алиас `project-docs` после переименования.
- Поддержка Claude Code / Codex как заявленная и протестированная.
- Веб-сайт, бейджи, скриншоты, демо-GIF.
- Публикация в маркетплейсы и пакетные менеджеры.
- Массовый бутстрап доков в старых проектах.

## 4. Допущения

| # | Допущение | Если не так — что меняется |
|---|---|---|
| 1 | `Vlad175cm/autodocs` свободен | Проверено; если появится — другое имя или спросить |
| 2 | GitHub-токен имеет права `repo` | Проверено; иначе `gh auth refresh` |
| 3 | Git-автор — `Vladislav <Vlad175cm@users.noreply.github.com>` | Коммит от другого имени |
| 4 | Скил можно переименовать без внешних потребителей | Обновить `AGENTS.md` и симлинк; алиас не нужен |
| 5 | `install.sh` — bash, без зависимостей кроме git | Добавить проверку или переписать |
| 6 | README без сырых логов тестов | Ссылки на `notes/` не публикуются |
| 7 | Проектные доки на русском, README — EN/RU | Перевести доки или сменить язык |
| 8 | Релиз `v1.0.0` — первый и единственный тег | Позже можно выпустить `v1.0.1` |

## 5. Открытые вопросы

Блокирующих нет. Принятые дефолты по неотвеченным Q:

- Q2 — оба обещания, акцент на гейте.
- Q3 — аудитория OpenCode.
- Q4 — симлинк.
- Q6 — `--check` не нужен.
- Q8 — OpenCode + оговорка.
- Q13 — CI не нужен.
- Q15 — `check-docs.sh` не нужен.
- Q19 — GitHub Issues.
- Q20 — бюджетных ограничений нет.
- Q21 — раздел «Tested» с 5/5, 3/3, E2E.

## 6. Подход

1. **Переименовать и перенести, а не копировать.** Репозиторий становится единственным
   источником скила; `~/.config/opencode/skills/autodocs` — симлинк на него. Так
   `git pull` обновляет установку, а старый `project-docs` не остаётся дублем.
2. **Гейт в `AGENTS.md` — часть поставки, но не автоматическая правка.** В репозитории
   лежит `AGENTS.snippet.md`; `install.sh` печатает инструкцию и правит конфиг только
   с `--with-agents`, с резервной копией.
3. **README от первого лица.** Это не корпоративный продукт, а личный опыт: проблема,
   решение, как поставить, что внутри, чем проверено.
4. **Dogfooding.** Проект ведёт свои `docs/` по тому же скилу; это одновременно
   демонстрация и история релиза.
5. **Публикация через `gh`.** `gh repo create`, push, tag, release; без CI и лишних
   артефактов.

## 7. Безопасность, данные и приватность

- **Активы:** глобальный `AGENTS.md` пользователя, существующая установка скила,
  GitHub-токен.
- **install.sh:** без флага не трогает `AGENTS.md`; с `--with-agents` делает backup
  `AGENTS.md.bak.YYYYMMDD-HHMMSS` и вставляет блок между маркерами. Существующую
  не-симлинк папку не удаляет без `--force`.
- **Секреты:** в репозитории нет токенов, ключей и приватных URL; README не содержит
  локальных абсолютных путей.
- **PII:** нет; автор — публичный GitHub-профиль.
- **Сеть:** `install.sh` работает локально; `gh` используется только при публикации.
- **Права:** репозиторий публичный, лицензия MIT; код скила не выполняет сетевых
  запросов и не читает секреты.
- **Откат:** удалить симлинк и восстановить `AGENTS.md` из backup; удалить репозиторий
  или сделать private при ошибке.

## 8. Файлы

| Файл | Создать/изменить | Ответственность |
|---|---|---|
| `SKILL.md` | перенести + переименовать | Правила скила `autodocs` |
| `references/templates.md` | перенести | Шаблоны четырёх доков |
| `README.md` | создать | English README, первое лицо |
| `README.ru.md` | создать | Russian README, первое лицо |
| `install.sh` | создать | Симлинк, `--force`, `--with-agents` |
| `AGENTS.snippet.md` | создать | Готовый блок для глобального `AGENTS.md` |
| `LICENSE` | создать | MIT, 2026 Vlad175cm |
| `.gitignore` | создать | Мусор ОС и редакторов |
| `docs/PROJECT.md` | создать | Цели, состояние, архитектура, запуск, риски |
| `docs/TASKS.md` | создать | T-001 релиз, DONE |
| `docs/CHANGELOG.md` | создать | Запись о v1.0.0 |
| `docs/DECISIONS.md` | создать | D-001–D-003 |
| `docs/plans/*` | оставить | Опросник и этот план |
| `~/.config/opencode/AGENTS.md` | изменить | Ссылка на `autodocs`, маркеры |
| `~/.config/opencode/skills/autodocs` | создать симлинк | Установка |
| `~/.config/opencode/skills/project-docs` | удалить | Старое имя |

## 9. Задачи

### Задача 1: Перенести и переименовать скил

Цель: репозиторий — единственный источник скила, старое имя убрано.
Файлы: `SKILL.md`, `references/templates.md`, `~/.config/opencode/skills/*`, `AGENTS.md`

Шаги:
- [ ] Перенести `SKILL.md` и `references/` в `~/projects/autodocs-dev/`.
- [ ] В `SKILL.md` заменить `name: project-docs` на `name: autodocs`; проверить, что
      описание и текст не ссылаются на старое имя.
- [ ] Удалить старую папку `~/.config/opencode/skills/project-docs`.
- [ ] Создать симлинк `~/.config/opencode/skills/autodocs -> ~/projects/autodocs-dev`.
- [ ] В глобальном `AGENTS.md` заменить `project-docs` на `autodocs`, обернуть блок
      маркерами `<!-- autodocs:begin/end -->`.

Проверка: `head -3 SKILL.md` → `name: autodocs`; `readlink -f ~/.config/opencode/skills/autodocs` → путь проекта; `grep -n "autodocs" ~/.config/opencode/AGENTS.md`.
Готово, когда: симлинк работает, старой папки нет, правило ссылается на новое имя.

### Задача 2: Написать README и упаковку

Цель: репозиторий понятен внешнему пользователю и устанавливается одной командой.
Файлы: `README.md`, `README.ru.md`, `install.sh`, `AGENTS.snippet.md`, `LICENSE`, `.gitignore`

Шаги:
- [ ] README EN: проблема, что делает, четыре файла, гейт, установка, использование,
      совместимость, «Tested», лицензия, подпись.
- [ ] README RU: тот же смысл, не подстрочник; ссылки друг на друга.
- [ ] `AGENTS.snippet.md`: блок гейта с маркерами и именем `autodocs`.
- [ ] `install.sh`: `set -euo pipefail`, проверка `SKILL.md`, симлинк, `--force`,
      `--with-agents`, backup, понятные ошибки.
- [ ] `LICENSE` MIT, `.gitignore`.

Проверка: `bash -n install.sh`; `grep -n "autodocs" README.md README.ru.md AGENTS.snippet.md`; ссылки `README.ru.md`/`README.md` существуют.
Готово, когда: все файлы на месте, README читается без знания проекта.

### Задача 3: Проверить install.sh в песочнице

Цель: установка не ломает чужой конфиг и повторяется.
Файлы: `install.sh`, временный `HOME`

Шаги:
- [ ] `tmp=$(mktemp -d)`; `HOME=$tmp XDG_CONFIG_HOME=$tmp/.config ./install.sh` → симлинк.
- [ ] Повторный запуск → идемпотентно.
- [ ] Существующая папка без `--force` → ошибка и код ≠ 0.
- [ ] `--force` → замена.
- [ ] `--with-agents` на тестовом `AGENTS.md` → блок, backup, повторный запуск не дублирует.
- [ ] Удалить `tmp`.

Проверка: `readlink`, `grep`, `test -f *.bak.*`, коды возврата.
Готово, когда: все пять сценариев проходят, реальный `AGENTS.md` не изменён.

### Задача 4: Проверить скил после переименования

Цель: `autodocs` реально работает в чистом проекте.
Файлы: временный проект вне репозитория

Шаги:
- [ ] Скопировать `base` из локального тестового стенда.
- [ ] Запустить субагента с задачей «добавь multiply и тест».
- [ ] Проверить четыре файла, `T-001`, CHANGELOG, строку `Документация:`.

Проверка: `test -f docs/*.md`, `grep T-001`, `git status`.
Готово, когда: субагент создал доки через `autodocs`.

### Задача 5: Собрать git-историю

Цель: чистый первый коммит без мусора.
Файлы: `.git`, репозиторий

Шаги:
- [ ] `git init -b main`; проверить `git status`.
- [ ] Убедиться, что нет сырых логов, `__pycache__`, локальных путей.
- [ ] `git add -A`; commit `feat: initial autodocs skill`.

Проверка: `git log --oneline`, `git ls-files`.
Готово, когда: один коммит, рабочее дерево чистое.

### Задача 6: Опубликовать на GitHub

Цель: публичный репозиторий, тег и релиз.
Файлы: GitHub `Vlad175cm/autodocs`

Шаги:
- [ ] `gh repo create Vlad175cm/autodocs --public --source=. --remote=origin --push`.
- [ ] `gh repo edit --description ... --add-topic ...`.
- [ ] `git tag -a v1.0.0 -m "v1.0.0"`; `git push origin v1.0.0`.
- [ ] `gh release create v1.0.0 --title "v1.0.0" --notes ...`.
- [ ] Проверить raw README и страницу релиза.

Проверка: `gh repo view Vlad175cm/autodocs --json visibility,url,defaultBranchRef`; `gh release view v1.0.0`.
Готово, когда: репозиторий public, main совпадает, релиз виден.

### Задача 7: Финальная приёмка и уборка

Цель: все критерии выполнены, временные артефакты не попали в репозиторий.
Файлы: проект, `/tmp`

Шаги:
- [ ] Прогнать чек-лист из раздела 2.
- [ ] Проверить, что в репозитории нет `/tmp`, `~/`, токенов.
- [ ] Оставить тестовый стенд в `/tmp`, удалить временный проект проверки.
- [ ] Записать финальный отчёт.

Проверка: в файлах нет абсолютных путей и токенов (поиск по префиксам токенов — пусто).
Готово, когда: все пункты отмечены, репозиторий и релиз доступны.

## 10. Риски

| Риск | Вероятность | Чем ловим |
|---|---|---|
| Репозиторий `autodocs` уже существует | Низкая | Проверено `gh repo view`; при появлении — спросить |
| Переименование ломает текущую сессию/каталог скилов | Средняя | Симлинк; новая сессия; проверка субагентом |
| `--with-agents` испортит глобальный `AGENTS.md` | Средняя | Песочница, backup, маркеры, повторный запуск |
| В README попадут локальные пути или логи | Средняя | `git grep`, ручное чтение |
| Публичный релиз с неверной лицензией/автором | Низкая | Проверить `LICENSE` и git-автора |
| Тег и Release рассинхронизированы | Низкая | `gh release view`, `git ls-remote --tags` |
| Скил не находится после переименования | Средняя | Симлинк, проверка субагентом, restart OpenCode |
| README обещает больше, чем проверено | Средняя | Оговорка про другие агенты; раздел Tested без цифр, которых нет |

## 11. Финальная проверка

```bash
cd ~/projects/autodocs-dev
test -f SKILL.md && test -f README.md && test -f README.ru.md \
  && test -f install.sh && test -f AGENTS.snippet.md && test -f LICENSE \
  && test -f docs/PROJECT.md && test -f docs/TASKS.md \
  && test -f docs/CHANGELOG.md && test -f docs/DECISIONS.md && echo "files OK"
head -3 SKILL.md | grep -q 'name: autodocs' && echo "skill name OK"
readlink -f ~/.config/opencode/skills/autodocs
bash -n install.sh && echo "syntax OK"
git status --short
git log --oneline
gh repo view Vlad175cm/autodocs --json visibility,url,defaultBranchRef
gh release view v1.0.0 --repo Vlad175cm/autodocs
curl -fsSL https://raw.githubusercontent.com/Vlad175cm/autodocs/main/README.md | head -5
```

Ожидаемо: `files OK`, `skill name OK`, путь `~/projects/autodocs-dev`, `syntax OK`,
чистое дерево, один коммит, `PUBLIC`, релиз `v1.0.0`, первые строки README.

## 12. Если что-то пошло не так

| Признак | Действие |
|---|---|
| `gh repo create` говорит, что имя занято | Остановиться, спросить другое имя или использовать private |
| Симлинк не работает / скил не найден | Проверить `readlink`, `SKILL.md`, перезапустить OpenCode |
| `install.sh --with-agents` испортил `AGENTS.md` | Восстановить из `AGENTS.md.bak.*`, проверить маркеры |
| В репозиторий попал тестовый лог | `git rm --cached`, добавить в `.gitignore`, amend до push |
| Push отклонён | Проверить `gh auth status`, remote URL, права токена |
| Тег создан не на том коммите | Удалить локально и на remote, поставить заново |
| README содержит ложное утверждение | Исправить, force-push только до публикации; после — новый коммит |
| Нужно откатить релиз | `gh release delete v1.0.0`, удалить тег, сделать private или удалить репозиторий |
