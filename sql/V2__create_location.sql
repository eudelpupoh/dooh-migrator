CREATE TABLE location (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    latitude   NUMERIC(10, 7) NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude  NUMERIC(11, 7) NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
