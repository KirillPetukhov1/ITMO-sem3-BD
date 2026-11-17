BEGIN;
DO $$
DECLARE
    t int;
    p int;
    a int;
    b int;
    m int;
    rule_name text;
BEGIN
    INSERT INTO transport_type(name) VALUES ('test_' || txid_current()) RETURNING type_id INTO t;
    INSERT INTO person(last_name, first_name, role)
        VALUES ('Тестов', 'Иван', 'пассажир') RETURNING person_id INTO p;
    INSERT INTO place(name, kind, transport_type_id)
        VALUES ('A', 'палуба', t) RETURNING place_id INTO a;
    INSERT INTO place(name, kind, transport_type_id)
        VALUES ('B', 'трап', t) RETURNING place_id INTO b;
    INSERT INTO movement(person_id, origin_place_id, destination_place_id)
        VALUES (p, a, b) RETURNING movement_id INTO m;
    BEGIN
        INSERT INTO movement(person_id, origin_place_id, destination_place_id) VALUES (p, a, a);
        RAISE EXCEPTION 'Invalid INSERT accepted';
    EXCEPTION WHEN check_violation THEN
        GET STACKED DIAGNOSTICS rule_name = CONSTRAINT_NAME;
        IF rule_name IS DISTINCT FROM 'movement_distinct_places' THEN RAISE; END IF;
    END;
    BEGIN
        UPDATE movement SET destination_place_id = a WHERE movement_id = m;
        RAISE EXCEPTION 'Invalid UPDATE accepted';
    EXCEPTION WHEN check_violation THEN
        GET STACKED DIAGNOSTICS rule_name = CONSTRAINT_NAME;
        IF rule_name IS DISTINCT FROM 'movement_distinct_places' THEN RAISE; END IF;
    END;
    DELETE FROM place WHERE place_id = b;
    IF NOT EXISTS (SELECT 1 FROM movement WHERE movement_id = m
                   AND origin_place_id = a AND destination_place_id IS NULL) THEN
        RAISE EXCEPTION 'ON DELETE SET NULL failed';
    END IF;
    RAISE NOTICE 'OK';
END;
$$;
ROLLBACK;
