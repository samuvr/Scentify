# Scentify

- **La app móvil (`app-movil/`) es el producto principal.** Toda novedad que vea el usuario va
  también en la app, en el mismo PR que la web. Si algo no puede ir, se dice en el PR y por qué.
  La única excepción es `/admin`, que es solo web.
- La app habla con el servidor por `/api/v1` (`docs/api-v1.md`): si una novedad necesita datos,
  su ruta va ahí. Hay versiones antiguas instaladas: no quites ni cambies campos que ya se usan.
- La lógica pura va en `src/dominio`, que comparten la web y la app (`@/dominio/*`).
- Antes de tocar la app, lee `app-movil/AGENTS.md`.
- Comprobar: `npx tsc --noEmit` en la raíz y en `app-movil/`, `npx vitest run` con
  `DATABASE_URL` (sin ella se saltan los de integración) y `npm run build`.
