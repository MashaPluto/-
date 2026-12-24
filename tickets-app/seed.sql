INSERT INTO users (name, email, role) VALUES
  ('Анна Студентова', 'anna@example.com', 'student'),
  ('Борис Сотрудников', 'boris@example.com', 'staff');

INSERT INTO tickets (title, description, status, user_id) VALUES
  ('Не работает проектор', 'Аудитория 305', 'new', 1),
  ('Нет доступа к Wi-Fi',  'Общежитие №2', 'in_progress', 1);

INSERT INTO comments (ticket_id, user_id, body) VALUES
  (1, 2, 'Принял в работу');
