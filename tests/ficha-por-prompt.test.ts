/** Alta mediante prompt: el prompt para el agente de IA y la lectura de su respuesta. */
import { describe, expect, it } from 'vitest';
import { leerRespuestaFicha, promptFichaManual } from '@/dominio/ficha-por-prompt';

const FAMILIAS = [
  { id: 'f-amad', slug: 'amaderado', nombre: 'Amaderado' },
  { id: 'f-dulce', slug: 'dulce', nombre: 'Dulce' },
  { id: 'f-marino', slug: 'marino', nombre: 'Marino / Acuático' },
  { id: 'f-fesp', slug: 'fresco-especiado', nombre: 'Fresco especiado' },
];
const CONTEXTOS = [
  { id: 'c-ofi', nombre: 'Oficina' },
  { id: 'c-cita', nombre: 'Cita' },
];

describe('prompt del alta manual', () => {
  const texto = promptFichaManual(
    { nombre: 'Rare Blend', marca: 'Casa Pequeña', concentracion: 'EDP' },
    FAMILIAS,
    CONTEXTOS.map((c) => c.nombre),
  );

  it('lleva el perfume, las familias por identificador, los contextos y el formato JSON', () => {
    expect(texto).toContain('Rare Blend de Casa Pequeña (EDP)');
    expect(texto).toContain('- marino: Marino / Acuático');
    expect(texto).toContain('- fresco-especiado: Fresco especiado');
    expect(texto).toContain('- Oficina\n- Cita');
    expect(texto).toContain('```json');
    expect(texto).toContain('"estaciones"');
    expect(texto).toContain('PRIMAVERA, VERANO, OTONO, INVIERNO');
    expect(texto).toContain('"parecidos"');
    expect(texto).not.toContain('Fragrantica');
  });

  it('el ejemplo del formato se lee con el propio lector', () => {
    const ejemplo = texto.slice(texto.indexOf('```json'));
    const lectura = leerRespuestaFicha(ejemplo, FAMILIAS, CONTEXTOS);
    expect(lectura.ok).toBe(true);
    expect(lectura.ok && lectura.ficha.parecidos).toEqual([
      { nombre: 'Nombre de otro perfume', marca: 'Su marca' },
    ]);
  });
});

describe('lectura de la respuesta del agente', () => {
  it('lee una respuesta con texto alrededor y el JSON en un bloque de código', () => {
    const respuesta = `Aquí tienes la ficha:

\`\`\`json
{
  "nombre": "Rare Blend",
  "marca": "Casa Pequeña",
  "concentracion": "Eau de Parfum",
  "anio": "2023",
  "notas": { "salida": ["Bergamota", "bergamota", "Pimienta rosa"], "corazón": "Iris, Lavanda", "fondo": ["Vainilla"] },
  "acordes": ["amaderado", "dulce"],
  "familias": ["amaderado", "Fresco-especiado", "gourmand"],
  "estaciones": ["OTOÑO", "Invierno", "monzón"],
  "momentos": ["NOCHE"],
  "contextos": ["cita", "Boda"],
  "parecidos": [{ "nombre": "Eros", "marca": "Versace" }, "Khamrah de Lattafa", { "nombre": "Eros", "marca": "Versace" }, { "marca": "Sin nombre" }],
  "resumen": "Cálido y cremoso.",
  "fuentes": ["https://casapequena.example/rare-blend", "no es una url"]
}
\`\`\`
Espero que te sirva.`;
    const lectura = leerRespuestaFicha(respuesta, FAMILIAS, CONTEXTOS);
    expect(lectura.ok).toBe(true);
    if (!lectura.ok) return;
    const f = lectura.ficha;
    expect(f.concentracion).toBe('EDP');
    expect(f.anio).toBe(2023);
    expect(f.notas).toEqual([
      { nombre: 'Bergamota', nivel: 'SALIDA' },
      { nombre: 'Pimienta rosa', nivel: 'SALIDA' },
      { nombre: 'Iris', nivel: 'CORAZON' },
      { nombre: 'Lavanda', nivel: 'CORAZON' },
      { nombre: 'Vainilla', nivel: 'FONDO' },
    ]);
    expect(f.familiaIds).toEqual(['f-amad', 'f-fesp']);
    expect(f.estaciones).toEqual(['OTONO', 'INVIERNO']);
    expect(f.momentos).toEqual(['NOCHE']);
    expect(f.contextoIds).toEqual(['c-cita']);
    expect(f.fuentes).toEqual(['https://casapequena.example/rare-blend']);
    expect(f.parecidos).toEqual([
      { nombre: 'Eros', marca: 'Versace' },
      { nombre: 'Khamrah de Lattafa', marca: null },
    ]);
    expect(f.descartado).toEqual(['familia «gourmand»', 'contexto «Boda»', 'estación «monzón»']);
  });

  it('sin familias válidas, las saca de los acordes', () => {
    const lectura = leerRespuestaFicha(
      '{"acordes": ["Woody", "marino"], "estaciones": ["VERANO"], "momentos": ["DIA"]}',
      FAMILIAS,
      CONTEXTOS,
    );
    expect(lectura.ok && lectura.ficha.familiaIds).toEqual(['f-amad', 'f-marino']);
  });

  it('falla si no hay JSON o si no trae nada útil', () => {
    expect(leerRespuestaFicha('No he encontrado nada', FAMILIAS, CONTEXTOS).ok).toBe(false);
    expect(leerRespuestaFicha('{"nombre": "X", "anio": 1500}', FAMILIAS, CONTEXTOS).ok).toBe(false);
  });
});
