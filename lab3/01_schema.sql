BEGIN;

CREATE TABLE transport_type (
    type_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE transport (
    transport_id SERIAL PRIMARY KEY,
    type_id INT NOT NULL REFERENCES transport_type(type_id) ON DELETE RESTRICT,
    name VARCHAR(100) UNIQUE,
    capacity INT CHECK (capacity > 0)
);

CREATE TABLE place (
    place_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    kind VARCHAR(30) NOT NULL CHECK (kind IN
        ('стол','набережная','шлюпка','борт','палуба','каюта','койка','трап')),
    description TEXT,
    transport_type_id INT NOT NULL REFERENCES transport_type(type_id) ON DELETE RESTRICT
);

CREATE TABLE person (
    person_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    role VARCHAR(30) NOT NULL CHECK (role IN
        ('капитан','пассажир','извозчик','помощник','гребец','прохожий'))
);

CREATE TABLE worker (
    worker_id SERIAL PRIMARY KEY,
    person_id INT NOT NULL REFERENCES person(person_id) ON DELETE CASCADE,
    transport_id INT NOT NULL REFERENCES transport(transport_id) ON DELETE CASCADE,
    position VARCHAR(50) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT uq_worker UNIQUE (person_id, transport_id, position)
);

CREATE TABLE movement (
    movement_id SERIAL PRIMARY KEY,
    person_id INT NOT NULL REFERENCES person(person_id) ON DELETE CASCADE,
    worker_id INT REFERENCES worker(worker_id) ON DELETE SET NULL,
    origin_place_id INT REFERENCES place(place_id) ON DELETE SET NULL,
    destination_place_id INT REFERENCES place(place_id) ON DELETE SET NULL
);

COMMIT;
