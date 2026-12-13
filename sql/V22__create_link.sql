-- Enlace de atribución: el QR apunta a short_link, que apunta aquí.
-- El destino no se guarda: cada módulo lo deriva de metadata al escanear.
CREATE TABLE link (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_campaign_id UUID NOT NULL REFERENCES client_campaign (id),
    screen_id          UUID NOT NULL REFERENCES screen (id),
    creative_id        UUID NOT NULL REFERENCES creativity (id),
    module             VARCHAR(32)  NOT NULL,
    status             VARCHAR(16)  NOT NULL,
    valid_from         TIMESTAMPTZ  NOT NULL DEFAULT now(),
    valid_until        TIMESTAMPTZ,
    metadata           JSONB        NOT NULL DEFAULT '{}'::jsonb,
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at         TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT ck_link_validity CHECK (valid_until IS NULL OR valid_until > valid_from)
);

CREATE INDEX idx_link_client_campaign ON link (client_campaign_id);
CREATE INDEX idx_link_screen          ON link (screen_id);
CREATE INDEX idx_link_creative        ON link (creative_id);

-- El código corto pasa a ser un puntero al link: sin URL larga obligatoria.
ALTER TABLE short_link
    ADD COLUMN link_id UUID REFERENCES link (id),
    ALTER COLUMN long_url DROP NOT NULL;
