-- Adds a "Paused" status to Tasks, for a task that's been started but is on hold
-- (blocked, waiting on something, deprioritized) without going back to Pending or
-- being marked Completed. Postgres's default auto-generated name for an unnamed
-- inline CHECK on Tasks.Status is tasks_status_check (both identifiers unquoted,
-- so they fold to lowercase) — if a prior deploy renamed it, adjust the DROP below.
ALTER TABLE Tasks DROP CONSTRAINT IF EXISTS tasks_status_check;
ALTER TABLE Tasks ADD CONSTRAINT tasks_status_check
  CHECK (Status IN ('Pending','InProgress','Paused','Completed'));
