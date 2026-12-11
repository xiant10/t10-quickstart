-- Written by t10-deploy: the databases beside auth that the modules that are on
-- use, made when missing, so a volume made before a module was added gets it too.
SELECT format('CREATE DATABASE %I', name)
FROM unnest(array['workbench', 'collab']) AS name
WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = name)
\gexec
