/** Reconocer un perfume por la foto del frasco. La foto no se guarda. */
import 'server-only';
import { SIN_CONSUMO, sumarPeticion } from '@/dominio/coste-ia';
import {
  ESQUEMA_LECTURA_FOTO,
  leerLecturaFoto,
  PROMPT_LECTURA_FOTO,
  type LecturaFoto,
} from '@/dominio/lectura-foto';
import { candidatosDelCatalogo, etiquetaDeCandidato, type CandidatoDelCatalogo } from './catalogo';
import { clienteClaude, comoErrorIa, errorDeParada, textoDe, tokensDe } from './claude';
import { configIa, ErrorIa, exigirIa } from './config';
import { cerrarLlamada, reservarLlamada } from './registro';

export interface FotoLeida {
  llamadaId: string;
  lectura: LecturaFoto;
  candidatos: CandidatoDelCatalogo[];
}

/** `foto` es un data URL JPEG, ya validado. */
export async function leerFoto(userId: string, foto: string): Promise<FotoLeida> {
  await exigirIa(userId, 'foto');
  const modelo = configIa().modeloFoto;
  const llamadaId = await reservarLlamada(userId, { tipo: 'FOTO', origen: 'FOTO', modelo });
  const inicio = performance.now();
  let consumo = SIN_CONSUMO;
  try {
    const respuesta = await clienteClaude().messages.create(
      {
        model: modelo,
        // El razonamiento cuenta aqui: con el justo, se cortaria la respuesta.
        max_tokens: 4000,
        output_config: {
          effort: 'low',
          format: { type: 'json_schema', schema: ESQUEMA_LECTURA_FOTO },
        },
        messages: [
          {
            role: 'user',
            content: [
              {
                type: 'image',
                source: {
                  type: 'base64',
                  media_type: 'image/jpeg',
                  data: foto.slice(foto.indexOf(',') + 1),
                },
              },
              { type: 'text', text: PROMPT_LECTURA_FOTO },
            ],
          },
        ],
      },
      { timeout: 50_000 },
    );
    consumo = sumarPeticion(consumo, modelo, tokensDe(respuesta.usage));
    if (respuesta.stop_reason !== 'end_turn') throw errorDeParada(respuesta.stop_reason);
    const lectura = leerLecturaFoto(textoDe(respuesta.content));
    if (!lectura) throw new ErrorIa('PROVEEDOR', 'La lectura de la foto no se entiende. Prueba otra vez.');
    const ms = performance.now() - inicio;

    // Sin nombre no hay con que buscar.
    const candidatos = lectura.nombre
      ? await candidatosDelCatalogo(userId, { ...lectura, nombre: lectura.nombre })
      : [];
    await cerrarLlamada(llamadaId, {
      consumo,
      ms,
      resultado: lectura,
      candidatos: candidatos.map(etiquetaDeCandidato),
      nombre: lectura.nombre,
      marca: lectura.marca,
      concentracion: lectura.concentracion,
    });
    return { llamadaId, lectura, candidatos };
  } catch (error) {
    const e = comoErrorIa(error);
    await cerrarLlamada(llamadaId, { consumo, ms: performance.now() - inicio, error: e.message });
    throw e;
  }
}
