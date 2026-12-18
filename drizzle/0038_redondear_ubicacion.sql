-- La politica de privacidad promete que la ubicacion fija se guarda
-- redondeada a ~1 km (dos decimales). Las guardadas antes con «Usar mi
-- ubicacion» llevaban cuatro: se redondean aqui. Las nuevas ya llegan
-- redondeadas (`redondearCoordenada`).
UPDATE "ajuste"
SET "valor" = jsonb_set(
  jsonb_set("valor", '{lat}', to_jsonb(round(("valor"->>'lat')::numeric, 2))),
  '{lon}', to_jsonb(round(("valor"->>'lon')::numeric, 2))
)
WHERE "clave" = 'ubicacion'
  AND jsonb_typeof("valor"->'lat') = 'number'
  AND jsonb_typeof("valor"->'lon') = 'number';
