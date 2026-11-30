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

## Ссылки для КП

Подставьте свой `BASE = https://<username>.github.io/<repo>`:

| Демо | URL |
|------|-----|
| Витрина шаблонов | `{BASE}/` |
| До / После | `{BASE}/compare/` |
| Template 1 · корпоративный | `{BASE}/templates/template-1/` |
| Template 2 · технологичный | `{BASE}/templates/template-2/` |
| Template 3 · сервис | `{BASE}/templates/template-3/` |
| Template 4 · индустриальный | `{BASE}/templates/template-4/` |
| Template 5 · конверсионный | `{BASE}/templates/template-5/` |
| МегаСпорт | `{BASE}/templates/mega-sport/` |
| Витрина кейсов Кирова | `{BASE}/kirov-redesigns/` |

КП: [`commercial-proposal-temur.md`](commercial-proposal-temur.md)
