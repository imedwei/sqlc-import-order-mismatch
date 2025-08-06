# sqlc Import Order Issue with goimports

This demonstrates the issue where sqlc and goimports have different import ordering preferences, causing non-deterministic diffs.

## Problem

1. `sqlc generate` produces imports in a specific order
2. Pre-commit hooks (like goimports) reorder imports according to Go conventions
3. Running `sqlc generate` again produces different import ordering
4. This creates persistent diffs in version control

## Reproduction Steps

```bash
# 1. Generate initial code
sqlc generate

# 2. View current import order
head -20 sqlc/models.go
# Shows: custom packages first, then external packages

# 3. Run goimports (simulating pre-commit hook)
goimports -w sqlc/models.go

# 4. View reordered imports  
head -20 sqlc/models.go
# Would show: external packages first, then custom packages

# 5. Generate again
sqlc generate

# 6. See the diff - imports are back to sqlc's preferred order
git diff
```

## Expected Behavior

sqlc should generate imports in a consistent order that matches Go's standard import conventions (as enforced by goimports), or at minimum, should respect existing import ordering when regenerating.

## Current sqlc.yaml

```yaml
version: "2"
sql:
  - engine: "postgresql"
    queries: "query/"
    schema: "schema/"
    gen:
      go:
        package: "db"
        sql_package: "pgx/v5"
        out: "sqlc"
        emit_json_tags: true
        overrides:
          - column: "sync_data.details"
            go_type:
              import: "example.com/custom/dto"
              package: "dto"
              type: "SyncDetails"
```