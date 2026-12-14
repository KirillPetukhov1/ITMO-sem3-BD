\set ON_ERROR_STOP on
\encoding UTF8
\pset pager off
\o results/query_rows.txt
SELECT t."ИД", v."ДАТА"
FROM "Н_ТИПЫ_ВЕДОМОСТЕЙ" AS t
INNER JOIN "Н_ВЕДОМОСТИ" AS v
    ON t."ИД" = v."ТВ_ИД"
WHERE t."ИД" > 1
    AND v."ЧЛВК_ИД" > 117219;

SELECT p."ИД", o."НЗК", u."ГРУППА"
FROM "Н_ЛЮДИ" AS p
INNER JOIN "Н_ОБУЧЕНИЯ" AS o
    ON p."ИД" = o."ЧЛВК_ИД"
INNER JOIN "Н_УЧЕНИКИ" AS u
    ON o."ЧЛВК_ИД" = u."ЧЛВК_ИД"
    AND o."ВИД_ОБУЧ_ИД" = u."ВИД_ОБУЧ_ИД"
WHERE p."ФАМИЛИЯ" = 'Афанасьев'
    AND o."ЧЛВК_ИД" > 163276
    AND u."НАЧАЛО" > DATE '2011-11-21';
\o
\echo Результаты сохранены в results/query_rows.txt
