CREATE TABLE sync_data (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    details JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);