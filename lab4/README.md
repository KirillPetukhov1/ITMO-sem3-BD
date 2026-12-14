# Лабораторная работа: БД «Учебный процесс»

## Содержимое
- `report.docx` - краткий отчёт с SQL, нарисованными логическими и физическими планами, обоснованием индексов и выводами. Фактические планы пока не получены.
- `sql/00_inspect.sql` - проверка таблиц, типов, ограничений и существующих индексов.
- `sql/01_queries.sql` - оба SELECT; результаты сохраняются в `results/query_rows.txt`.
- `sql/02_explain.sql` - реальные EXPLAIN ANALYZE + BUFFERS.
- `sql/03_index_proposals.sql` - предложенный DDL.

## Запуск
Выполнять из корня распакованного каталога на компьютере с доступом к серверу `pg`. При необходимости добавьте `-U <логин>`. Директория `results/` должна существовать. Скрипты ожидают, что таблицы доступны по текущему `search_path`.

```sh
psql -X -h pg -d ucheb -f sql/00_inspect.sql > results/schema.txt
psql -X -h pg -d ucheb -f sql/01_queries.sql
psql -X -h pg -d ucheb -f sql/02_explain.sql
```