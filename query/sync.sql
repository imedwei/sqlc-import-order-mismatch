-- name: GetSyncData :many
SELECT * FROM sync_data;

-- name: CreateSyncData :one
INSERT INTO sync_data (name, details)
VALUES ($1, $2)
RETURNING *;