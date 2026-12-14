\set ON_ERROR_STOP on
\encoding UTF8
\pset pager off
SELECT current_database(), current_schema(), version();
SHOW search_path;
\d "Н_ТИПЫ_ВЕДОМОСТЕЙ"
\d "Н_ВЕДОМОСТИ"
\d "Н_ЛЮДИ"
\d "Н_ОБУЧЕНИЯ"
\d "Н_УЧЕНИКИ"
SELECT c.oid::regclass AS relation, c.reltuples AS estimated_rows,
       c.relpages AS estimated_pages
FROM pg_class c WHERE c.oid IN (to_regclass('"Н_ТИПЫ_ВЕДОМОСТЕЙ"'), to_regclass('"Н_ВЕДОМОСТИ"'), to_regclass('"Н_ЛЮДИ"'), to_regclass('"Н_ОБУЧЕНИЯ"'), to_regclass('"Н_УЧЕНИКИ"'));
SELECT i.indrelid::regclass AS relation,
       pg_get_indexdef(i.indexrelid) AS definition,
       i.indisvalid, i.indisprimary
FROM pg_index i WHERE i.indrelid IN (to_regclass('"Н_ТИПЫ_ВЕДОМОСТЕЙ"'), to_regclass('"Н_ВЕДОМОСТИ"'), to_regclass('"Н_ЛЮДИ"'), to_regclass('"Н_ОБУЧЕНИЯ"'), to_regclass('"Н_УЧЕНИКИ"'))
ORDER BY 1, 2;
