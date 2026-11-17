BEGIN;

CREATE OR REPLACE FUNCTION check_movement_route()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.origin_place_id = NEW.destination_place_id THEN
        RAISE EXCEPTION 'Начало и конец перемещения совпадают'
            USING ERRCODE = '23514', CONSTRAINT = 'movement_distinct_places';
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS check_route ON movement;
CREATE TRIGGER check_route
BEFORE INSERT OR UPDATE OF origin_place_id, destination_place_id ON movement
FOR EACH ROW EXECUTE FUNCTION check_movement_route();

COMMIT;
