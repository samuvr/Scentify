ALTER TABLE "llamada_ia" DROP CONSTRAINT "llamada_ia_user_id_usuario_id_fk";
--> statement-breakpoint
ALTER TABLE "llamada_ia" ALTER COLUMN "user_id" DROP NOT NULL;--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "llamada_ia" ADD CONSTRAINT "llamada_ia_user_id_usuario_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."usuario"("id") ON DELETE set null ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
