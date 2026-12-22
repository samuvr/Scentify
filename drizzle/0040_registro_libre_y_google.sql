ALTER TABLE "usuario" ADD COLUMN "google_sub" text;--> statement-breakpoint
ALTER TABLE "usuario" ADD COLUMN "correo_verificado_en" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "usuario" ADD COLUMN "tutorial_visto_en" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "usuario" ADD COLUMN "ultima_actividad_en" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "usuario" ADD CONSTRAINT "usuario_google_sub_unique" UNIQUE("google_sub");--> statement-breakpoint
-- Las cuentas de antes entraron con codigo de invitacion: son de gente
-- conocida, asi que su correo se da por bueno y vincular Google no les quita
-- la contraseña. Ya saben usar la app: el tutorial no les sale solo.
UPDATE "usuario" SET
  "correo_verificado_en" = now(),
  "tutorial_visto_en" = now(),
  "ultima_actividad_en" = greatest(
    (SELECT max("usado_en") FROM "token_api" WHERE "token_api"."user_id" = "usuario"."id"),
    (SELECT max("creado_en") FROM "uso" WHERE "uso"."user_id" = "usuario"."id")
  );
