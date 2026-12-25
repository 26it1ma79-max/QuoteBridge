BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "service_request" (
    "id" bigserial PRIMARY KEY,
    "customerName" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "address" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261223011907222', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223011907222', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
