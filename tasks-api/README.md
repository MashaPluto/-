# Tasks API

REST API для задач на Go + PostgreSQL.

## Стек

- Go 1.22+ (нужен для `r.PathValue` и методов в `ServeMux`)
- PostgreSQL 16
- pgx/v5
- Docker Compose (база + Adminer)

## Эндпоинты

| Метод | Путь | Тело | Ответ |
|---|---|---|---|
| `GET` | `/health` | — | `200` `{"status":"ok"}` |
| `GET` | `/tasks` | — | `200` массив задач |
| `GET` | `/tasks/{id}` | — | `200` / `404` / `400` |
| `POST` | `/tasks` | `{"title":"..."}` | `201` / `400` / `422` |
| `DELETE` | `/tasks/{id}` | — | `204` / `404` / `400` |

## Запуск

```bash
docker compose up -d
go run .
```

База: `postgres://app:secret@localhost:5432/app`
Adminer: http://localhost:8081 (PostgreSQL / db / app / secret / app)

## Примеры

```bash
curl localhost:8080/health
curl localhost:8080/tasks
curl -X POST localhost:8080/tasks -H 'Content-Type: application/json' -d '{"title":"Задача"}'
curl localhost:8080/tasks/1
curl -X DELETE localhost:8080/tasks/1
```

## Сброс базы

```bash
docker compose down -v
```
