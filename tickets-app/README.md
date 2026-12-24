# Заявки в IT-отдел вуза

## Запуск

1. Скопируйте `.env.example` в `.env` и при необходимости поправьте.
2. `docker compose up --build`
3. Откройте `http://localhost:8080/health` — должно быть `{"status":"ok"}`.

## Роли

| Участник | Роль | Файлы |
|---|---|---|
| Русских М.И. | Архитектор данных + интегратор | `schema.sql`, `seed.sql`, `README.md`, фронт |
| Меликаева Т.И. | Бэкендер А | `store.go`, `model.go` |
| Серова А.А. | Бэкендер Б | `handlers.go`, `main.go` |

Сборщик проекта — Русских М.И.

## API

| Метод | Путь | Тело запроса | Успех | Ошибки |
|---|---|---|---|---|
| GET    | /health              | —                                        | 200, `{"status":"ok"}` | — |
| GET    | /tickets             | —                                        | 200, массив Ticket     | 500 |
| GET    | /tickets/{id}        | —                                        | 200, Ticket            | 400, 404 |
| POST   | /tickets             | `{"title":"...","description":"...","user_id":1}` | 201, Ticket   | 400, 422 |
| PATCH  | /tickets/{id}        | `{"status":"done"}`                      | 200, Ticket            | 400, 404, 422 |
| DELETE | /tickets/{id}        | —                                        | 204                    | 400, 404 |
| GET    | /tickets/{id}/comments | —                                      | 200, массив Comment    | 400, 404 |
| POST   | /tickets/{id}/comments | `{"user_id":1,"body":"..."}`           | 201, Comment           | 400, 404, 422 |

### Объект Ticket

```json
{
  "id": 1,
  "title": "Не работает проектор",
  "description": "В аудитории 305",
  "status": "new",
  "user_id": 3,
  "created_at": "2026-09-21T09:38:37+05:00",
  "updated_at": "2026-09-21T09:38:37+05:00"
}
```

### Объект Comment

```json
{"id": 1, "ticket_id": 1, "user_id": 2, "body": "Принял в работу", "created_at": "2026-09-21T10:00:00+05:00"}
```

### Коды ошибок

- `400` — некорректный id в пути (не число)
- `404` — сущность не найдена
- `422` — тело запроса не прошло валидацию (пустой `title`, неверный `status`, несуществующий `user_id`)
- `500` — внутренняя ошибка (текст клиенту не отдаём, пишем в лог)
