ALTER TABLE "uso" DROP CONSTRAINT "ck_uso_estaciones_efectivas";--> statement-breakpoint
ALTER TABLE "nota" ADD COLUMN "propuesta" boolean DEFAULT false NOT NULL;--> statement-breakpoint
ALTER TABLE "uso" ADD CONSTRAINT "ck_uso_estaciones_efectivas" CHECK (cardinality("uso"."estaciones_efectivas") between 1 and 4);