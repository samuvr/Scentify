CREATE TABLE IF NOT EXISTS "enlace_restablecer" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"hash" text NOT NULL,
	"creado_en" timestamp with time zone DEFAULT now() NOT NULL,
	"caduca_en" timestamp with time zone NOT NULL,
	"usado_en" timestamp with time zone
);
--> statement-breakpoint
ALTER TABLE "usuario" ADD COLUMN "sesiones_desde" timestamp with time zone;--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "enlace_restablecer" ADD CONSTRAINT "enlace_restablecer_user_id_usuario_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."usuario"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS "idx_enlace_restablecer_hash" ON "enlace_restablecer" USING btree ("hash");--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_enlace_restablecer_usuario" ON "enlace_restablecer" USING btree ("user_id");