CREATE TABLE IF NOT EXISTS "llamada_ia" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"tipo" text NOT NULL,
	"origen" text NOT NULL,
	"modelo" text NOT NULL,
	"estado" text DEFAULT 'EN_CURSO' NOT NULL,
	"nombre" text,
	"marca" text,
	"concentracion" text,
	"resultado" jsonb,
	"candidatos" text[],
	"tokens_entrada" integer DEFAULT 0 NOT NULL,
	"tokens_cache_lectura" integer DEFAULT 0 NOT NULL,
	"tokens_cache_escritura" integer DEFAULT 0 NOT NULL,
	"tokens_salida" integer DEFAULT 0 NOT NULL,
	"busquedas" integer DEFAULT 0 NOT NULL,
	"paginas" integer DEFAULT 0 NOT NULL,
	"ms" integer,
	"coste" double precision,
	"error" text,
	"acierto_marca" boolean,
	"acierto_nombre" boolean,
	"acierto_concentracion" boolean,
	"en_candidatos" boolean,
	"valoracion" text,
	"nota" text,
	"creado_en" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "ck_llamada_ia_tipo" CHECK ("llamada_ia"."tipo" in ('FOTO', 'FICHA')),
	CONSTRAINT "ck_llamada_ia_estado" CHECK ("llamada_ia"."estado" in ('EN_CURSO', 'OK', 'ERROR'))
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "llamada_ia" ADD CONSTRAINT "llamada_ia_user_id_usuario_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."usuario"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "idx_llamada_ia_tope" ON "llamada_ia" USING btree ("user_id","tipo","creado_en");