// La logica de dominio vive en la raiz del repo (src/dominio) y la comparten
// la web y la app. Metro tiene que vigilar esa carpeta y resolver sus
// dependencias (zod) tambien desde node_modules de la app: en EAS solo se
// instala la app (en local la raiz tiene su propio zod, de la misma version).
const path = require('node:path');
const { getDefaultConfig } = require('expo/metro-config');

const raiz = path.resolve(__dirname, '..');
const config = getDefaultConfig(__dirname);
config.watchFolders = [path.join(raiz, 'src', 'dominio')];
config.resolver.nodeModulesPaths = [path.join(__dirname, 'node_modules')];
module.exports = config;
