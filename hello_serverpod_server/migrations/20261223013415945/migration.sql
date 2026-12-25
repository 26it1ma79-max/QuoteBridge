BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quotation" (
    "id" bigserial PRIMARY KEY,
    "serviceRequestId" bigint NOT NULL,
    "providerName" text NOT NULL,
    "price" double precision NOT NULL,
    "message" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR hello_serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hello_serverpod', '20261223013415945', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223013415945', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
