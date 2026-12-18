/**
 * «Compartir → Scentify» con la respuesta del agente de IA: solo viaja el
 * JSON, compacto, hasta el alta.
 */
import { describe, expect, it } from 'vitest';
import { jsonDeRespuesta } from '@/dominio/ficha-por-prompt';
import { destinoDeCompartido } from '@/servicios/compartido';

const RESPUESTA = `Aquí tienes la ficha:

\`\`\`json
{
  "nombre": "Rare Blend",
  "marca": "Casa Pequeña",
  "estaciones": ["OTONO"]
}
\`\`\`
¿Algo más?`;

describe('jsonDeRespuesta', () => {
  it('saca el JSON compacto, sin el texto de alrededor', () => {
    expect(jsonDeRespuesta(RESPUESTA)).toBe(
      '{"nombre":"Rare Blend","marca":"Casa Pequeña","estaciones":["OTONO"]}',
    );
  });

  it('sin JSON, null', () => {
    expect(jsonDeRespuesta('https://www.ejemplo.com/perfume')).toBeNull();
    expect(jsonDeRespuesta('')).toBeNull();
  });
});

describe('destinoDeCompartido', () => {
  it('lleva al alta con la respuesta', () => {
    const destino = destinoDeCompartido({ text: RESPUESTA });
    const [ruta, query] = destino.split('?');
    expect(ruta).toBe('/coleccion/nuevo');
    expect(JSON.parse(new URLSearchParams(query).get('respuesta') ?? '')).toEqual({
      nombre: 'Rare Blend',
      marca: 'Casa Pequeña',
      estaciones: ['OTONO'],
    });
  });

  it('si el texto viene en el título también vale', () => {
    expect(destinoDeCompartido({ title: RESPUESTA })).toContain('respuesta=');
  });

  it('lo que no es una respuesta va al alta avisando', () => {
    expect(destinoDeCompartido({ url: 'https://www.fragrantica.es/perfume/A/B-1.html' })).toBe(
      '/coleccion/nuevo?compartido=no-reconocido',
    );
  });
});

describe('respuestaDeVarios', () => {
  it('reconoce la respuesta de varios y deja pasar la de uno', async () => {
    const { respuestaDeVarios } = await import('@/servicios/compartido');
    const varios = '```json\n{"perfumes":[{"nombre":"A"},{"nombre":"B"}]}\n```';
    expect(JSON.parse(respuestaDeVarios({ text: varios }) ?? 'null')).toEqual({
      perfumes: [{ nombre: 'A' }, { nombre: 'B' }],
    });
    expect(respuestaDeVarios({ text: RESPUESTA })).toBeNull();
  });
});
