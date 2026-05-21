CREATE TABLE "transaction" (
  "transaction_id" varchar PRIMARY KEY,
  "transaction_type" integer,
  "amount" decimal(10,2),
  "from_bankacc" varchar,
  "to_bankacc" varchar,
  "created_at" timestamp
);

CREATE TABLE "client" (
  "client_id" integer PRIMARY KEY,
  "first_name" varchar,
  "second_name" varchar,
  "full_name" varchar,
  "id_no" varchar,
  "address" varchar,
  "citizen_of" varchar,
  "date_of_birth" date,
  "city_of_birth" varchar,
  "created_at" timestamp
);

CREATE TABLE "account" (
  "acc_no" varchar PRIMARY KEY,
  "acc_name" varchar,
  "acc_currency" varchar,
  "acc_tarif" varchar,
  "client_id" integer,
  "status" varchar,
  "created_at" timestamp
);

CREATE TABLE "balance" (
  "created_at" date,
  "acc_no" varchar,
  "balance_all" decimal(10,2),
  "jistina_amount" decimal(10,2),
  "urok_amount" decimal(10,2),
  "poplatky_amount" decimal(10,2),
  PRIMARY KEY ("acc_no", "created_at")
);

CREATE TABLE "transaction_type" (
  "id" integer PRIMARY KEY,
  "transaction_type_text" varchar
);

COMMENT ON COLUMN "balance"."balance_all" IS 'GENERATED ALWAYS AS (jistina_amount + urok_amount + poplatky_amount)';

ALTER TABLE "account" ADD FOREIGN KEY ("client_id") REFERENCES "client" ("client_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "transaction" ADD FOREIGN KEY ("from_bankacc") REFERENCES "account" ("acc_no") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "transaction" ADD FOREIGN KEY ("to_bankacc") REFERENCES "account" ("acc_no") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "transaction" ADD FOREIGN KEY ("transaction_type") REFERENCES "transaction_type" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "balance" ADD FOREIGN KEY ("acc_no") REFERENCES "account" ("acc_no") DEFERRABLE INITIALLY IMMEDIATE;
