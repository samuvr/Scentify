/**
 * Semillas por usuario (seccion 11).
 *
 * El vocabulario global —notas y familias— se siembra en la migracion
 * `0001_semillas.sql`. Aqui solo se hace lo que necesita saber quien es el
 * usuario: crearlo si no existe e invocar `sembrar_usuario()`, que inserta los
 * seis contextos y los ajustes por defecto. (Los umbrales son comunes a todas las
 * cuentas: `/admin/umbrales`.)
 *
 * Idempotente: se puede ejecutar tantas veces como se quiera y nunca pisa un
 * ajuste que ya se haya cambiado desde la pantalla de configuracion.
 */
import './entorno';
import { randomUUID, scryptSync, randomBytes } from 'node:crypto';
import postgres from 'postgres';

const DATABASE_URL = process.env.DATABASE_URL;
if (!DATABASE_URL) {
  console.error(
    'Falta DATABASE_URL.\n' +
      'Copia .env.example a .env y pon ahi la cadena de conexion de Neon,\n' +
      'o pasala en la misma linea: DATABASE_URL=... npm run db:seed',
  );
  process.exit(1);
}

const userId = process.env.SCENTIFY_USER_ID ?? randomUUID();
// En minusculas: el login normaliza asi el correo antes de buscarlo, y si
// aqui se guardara con mayusculas no habria forma de entrar.
const email = (process.env.SCENTIFY_USER_EMAIL ?? 'yo@scentify.local').trim().toLowerCase();
const password = process.env.SCENTIFY_USER_PASSWORD;

/** scrypt con sal por usuario. Formato: scrypt$<sal hex>$<derivada hex>. */
function hashear(clave: string): string {
  const sal = randomBytes(16);
  return `scrypt$${sal.toString('hex')}$${scryptSync(clave, sal, 64).toString('hex')}`;
}

// '!' no es un hash valido en ningun formato, asi que ninguna clave puede
// coincidir con el: el usuario queda creado pero sin acceso hasta fijar clave.
const passwordHash = password ? hashear(password) : '!';

const sql = postgres(DATABASE_URL, { max: 1 });

try {
  /**
   * Al repetir la siembra, la contrasenia se actualiza si se ha dado una, y se
   * conserva si no.
   *
   * Antes el conflicto no tocaba el hash, y eso dejaba una trampa sin salida:
   * quien sembrara una primera vez sin SCENTIFY_USER_PASSWORD se quedaba con
   * el centinela '!' y volver a sembrar con contrasenia no lo arreglaba. El
   * usuario existia, la clave parecia correcta y el login la rechazaba sin
   * decir por que.
   *
   * La otra mitad importa igual: sin la condicion, sembrar sin contrasenia
   * sobre un usuario que ya la tenia le borraria el acceso.
   */
  const [usuario] = await sql`
    insert into usuario (id, email, password_hash, correo_verificado_en)
    values (${userId}, ${email}, ${passwordHash}, now())
    on conflict (email) do update set
      password_hash = case
        when ${Boolean(password)} then excluded.password_hash
        else usuario.password_hash
      end
    returning id, email, password_hash <> '!' as tiene_clave
  `;
  if (!usuario) throw new Error('No se pudo crear ni recuperar el usuario.');

  await sql`select sembrar_usuario(${usuario.id}::uuid)`;

  const [conteos] = await sql<
    { contextos: number; ajustes: number; notas: number; familias: number }[]
  >`
    select
      (select count(*)::int from contexto where user_id = ${usuario.id}) as contextos,
      (select count(*)::int from ajuste   where user_id = ${usuario.id}) as ajustes,
      (select count(*)::int from nota)                                   as notas,
      (select count(*)::int from familia)                                as familias
  `;
  if (!conteos) throw new Error('No se pudieron leer los conteos de semillas.');

  console.log(`Usuario ${usuario.email} (${usuario.id})`);
  console.log(`  contextos: ${conteos.contextos}   ajustes: ${conteos.ajustes}`);
  console.log(`  notas: ${conteos.notas}   familias: ${conteos.familias}`);
  // El estado del acceso se dice siempre, y se lee de la base, no de lo que
  // se creia haber hecho: es lo unico que decide si vas a poder entrar.
  if (password) {
    console.log('  contraseña: fijada');
  } else if (usuario.tiene_clave) {
    console.log('  contraseña: se conserva la que ya tenía');
  } else {
    console.log(
      '\nEste usuario NO tiene contraseña utilizable y no podrás entrar.\n' +
        'Añade SCENTIFY_USER_PASSWORD a tu .env y vuelve a ejecutar `npm run db:seed`.',
    );
  }
} finally {
  await sql.end();
}
