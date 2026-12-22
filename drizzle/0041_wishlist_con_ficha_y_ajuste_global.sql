CREATE TABLE IF NOT EXISTS "ajuste_global" (
	"clave" text PRIMARY KEY NOT NULL,
	"valor" jsonb NOT NULL,
	"actualizado_en" timestamp with time zone DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "wishlist" ADD COLUMN "ficha_id" uuid;--> statement-breakpoint
ALTER TABLE "wishlist" ADD COLUMN "contexto_ids" uuid[];--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "wishlist" ADD CONSTRAINT "wishlist_ficha_id_ficha_id_fk" FOREIGN KEY ("ficha_id") REFERENCES "public"."ficha"("id") ON DELETE set null ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_wishlist_ficha" ON "wishlist" USING btree ("ficha_id");--> statement-breakpoint
-- Los umbrales de temperatura pasan a ser comunes y se cambian desde /admin
-- (`ajuste_global`): las cuentas nuevas ya no se siembran con los suyos. Las
-- filas que hubiera no se borran: el portal enseña las de quien administra
-- para que pueda aplicarlas a todos.
CREATE OR REPLACE FUNCTION sembrar_usuario(p_user_id uuid) RETURNS void AS $$
BEGIN
  -- Los seis contextos. Entorno social y formalidad, nunca hora del dia.
  -- El gimnasio es atemporal: ni el momento ni la estacion cambian nada alli.
  -- A la oficina solo se va de dia; las citas y las ocasiones elegantes son
  -- sobre todo de noche. Cuantas veces a la semana se usa cada uno no se
  -- presupone: lo dice cada cual en configuracion.
  INSERT INTO "contexto" ("user_id", "slug", "nombre", "orden", "atemporal", "momentos", "pct_noche") VALUES
    (p_user_id, 'oficina',  'Oficina',          1, false, '{DIA}',       0),
    (p_user_id, 'gimnasio', 'Gimnasio',         2, true,  '{DIA,NOCHE}', 50),
    (p_user_id, 'cita',     'Cita',             3, false, '{DIA,NOCHE}', 80),
    (p_user_id, 'amigos',   'Amigos',           4, false, '{DIA,NOCHE}', 50),
    (p_user_id, 'elegante', 'Ocasión elegante', 5, false, '{DIA,NOCHE}', 80),
    (p_user_id, 'casa',     'Casa',             6, false, '{DIA,NOCHE}', 50)
  ON CONFLICT ("user_id", "slug") DO NOTHING;

  INSERT INTO "ajuste" ("user_id", "clave", "valor", "descripcion") VALUES
    (p_user_id, 'ubicacion',
      '{"modo": "auto"}'::jsonb,
      'Ubicacion para consultar el tiempo: automatica (por IP) o fija.')
  ON CONFLICT ("user_id", "clave") DO NOTHING;
END;
$$ LANGUAGE plpgsql;
