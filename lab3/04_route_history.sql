BEGIN;

CREATE TABLE IF NOT EXISTS movement_route_history (
    history_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    movement_id integer NOT NULL,
    changed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    old_origin_place_id integer,
    new_origin_place_id integer,
    old_destination_place_id integer,
    new_destination_place_id integer
);

CREATE OR REPLACE FUNCTION log_route_change()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO movement_route_history (
        movement_id, old_origin_place_id, new_origin_place_id,
        old_destination_place_id, new_destination_place_id
    ) VALUES (
        NEW.movement_id, OLD.origin_place_id, NEW.origin_place_id,
        OLD.destination_place_id, NEW.destination_place_id
    );
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS record_route_change ON movement;
CREATE TRIGGER record_route_change
AFTER UPDATE ON movement
FOR EACH ROW
WHEN (OLD.origin_place_id IS DISTINCT FROM NEW.origin_place_id
   OR OLD.destination_place_id IS DISTINCT FROM NEW.destination_place_id)
EXECUTE FUNCTION log_route_change();

COMMIT;
