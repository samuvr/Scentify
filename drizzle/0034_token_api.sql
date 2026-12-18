CREATE TABLE IF NOT EXISTS "token_api" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"hash" text NOT NULL,
	"dispositivo" text,
	"creado_en" timestamp with time zone DEFAULT now() NOT NULL,
	"usado_en" timestamp with time zone DEFAULT now() NOT NULL,
	"caduca_en" timestamp with time zone NOT NULL,
	CONSTRAINT "token_api_hash_unique" UNIQUE("hash")
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "token_api" ADD CONSTRAINT "token_api_user_id_usuario_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."usuario"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_token_api_usuario" ON "token_api" USING btree ("user_id");