# Демо редизайнов и шаблонов лендингов

Статический сайт для портфолио и коммерческих предложений: шаблоны, кейсы «До / После», редизайны.

## GitHub Pages

После публикации сайт будет по адресу:

`https://<username>.github.io/<repo>/`

### Быстрый старт

1. Создайте репозиторий на GitHub (например `site-demos`).
2. В корне проекта выполните:

```bash
git remote add origin https://github.com/<username>/<repo>.git
git branch -M main
git push -u origin main
```

3. GitHub → **Settings → Pages**:
   - Source: **Deploy from a branch**
   - Branch: **main** / folder: **/ (root)**
4. Через 1–2 минуты откройте `https://<username>.github.io/<repo>/`

Файл `.nojekyll` уже есть — GitHub не будет ломать пути через Jekyll.

## Ссылки для КП (клиенту)

**Отправляйте только это:**

| Назначение | URL |
|------|-----|
| **Клиентский вход** | `https://temurkvernadze-cell.github.io/site-demos/demo/` |
| До / После рядом | `…/compare/` |
| Конкретный кейс «Стало» | `…/kirov-redesigns/01-turmaster/` и т.д. |

Корень сайта сразу ведёт на `/demo/`. Шаблоны — служебный раздел: `/templates/` (в письмо как основную ссылку не ставить).

КП: [`commercial-proposal-temur.md`](commercial-proposal-temur.md)
