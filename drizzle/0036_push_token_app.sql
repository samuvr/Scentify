CREATE TABLE IF NOT EXISTS "push_recibo_pendiente" (
	"ticket_id" text PRIMARY KEY NOT NULL,
	"token" text NOT NULL,
	"creado_en" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "push_token_app" (
	"token" text PRIMARY KEY NOT NULL,
	"user_id" uuid NOT NULL,
	"sesion_id" uuid NOT NULL,
	"plataforma" text NOT NULL,
	"creado_en" timestamp with time zone DEFAULT now() NOT NULL,
	"actualizado_en" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "ck_push_token_app_plataforma" CHECK ("push_token_app"."plataforma" in ('ios', 'android'))
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "push_token_app" ADD CONSTRAINT "push_token_app_user_id_usuario_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."usuario"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "push_token_app" ADD CONSTRAINT "push_token_app_sesion_id_token_api_id_fk" FOREIGN KEY ("sesion_id") REFERENCES "public"."token_api"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_push_token_app_usuario" ON "push_token_app" USING btree ("user_id");