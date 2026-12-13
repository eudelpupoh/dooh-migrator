-- Enlaces cortos. El código (slug) no se guarda: se deriva del id secuencial
-- cifrado (Feistel 40 bits + HMAC-SHA256) en la librería dooh-link-shortener.
CREATE TABLE short_link (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    seq        BIGINT GENERATED ALWAYS AS IDENTITY,
    alias      VARCHAR(64),
    long_url   TEXT NOT NULL,
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_short_link_seq   UNIQUE (seq),
    CONSTRAINT uk_short_link_alias UNIQUE (alias)
);
