// La logica de dominio vive en la raiz del repo (src/dominio) y la comparten
// la web y la app. Metro tiene que vigilar esa carpeta. Lo que importe de npm
// tendria que estar tambien en el node_modules de la app: en EAS solo se
// instala la app. Ahora la app no usa nada de dominio que lo necesite (zod se
// queda en los modulos que solo usa el servidor).
const path = require('node:path');
const { getDefaultConfig } = require('expo/metro-config');

const raiz = path.resolve(__dirname, '..');
const config = getDefaultConfig(__dirname);
config.watchFolders = [path.join(raiz, 'src', 'dominio')];
config.resolver.nodeModulesPaths = [path.join(__dirname, 'node_modules')];
module.exports = config;
