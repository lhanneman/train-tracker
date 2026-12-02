BEGIN;

SET LOCAL lock_timeout = '5s';

-- Reports are read and written through the app's server-side database connection.
ALTER TABLE public."TrainReports" ENABLE ROW LEVEL SECURITY;
REVOKE ALL PRIVILEGES ON TABLE public."TrainReports" FROM PUBLIC, anon, authenticated;

COMMIT;
