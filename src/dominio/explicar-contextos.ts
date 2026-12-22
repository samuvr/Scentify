/**
 * Que son los contextos y como ajustarlos, igual en la web y en la app. Los
 * numeros salen del calculo de `reparto.ts` (peso = raiz de las veces por
 * semana, repartido entre dia y noche): si cambia, esto tambien.
 */
export interface BloqueDeAyuda {
  titulo: string;
  texto: string;
}

/** Lo que se ve siempre, encima de la lista. */
export const PARA_QUE_CONTEXTOS: BloqueDeAyuda[] = [
  {
    titulo: 'Para qué sirven',
    texto:
      'Un contexto es una ocasión: la oficina, una cita, el gimnasio. En cada perfume marcas para cuáles te lo pondrías, y cuando dices a cuál vas te sugiero solo los que valen para esa.',
  },
  {
    titulo: 'Qué me dices aquí',
    texto:
      'Cómo es tu semana: cuántas veces haces cada cosa y si es de día o de noche. Con eso calculo cuántos perfumes te hacen falta para cada ocasión, y de ahí salen el Reparto (en Análisis) y el veredicto de «¿Merece la pena?».',
  },
  {
    titulo: 'Cómo rellenarlo',
    texto:
      'Piensa en una semana normal. Si vas a la oficina de lunes a viernes, pon 5; si tienes una cita cada dos semanas, pon 0,5. Pon lo que haces, no lo que te gustaría hacer. Si dejas un contexto sin decir, no entra en esas cuentas.',
  },
];

/** El detalle, para quien quiera saber de donde salen las cuentas. */
export const COMO_SE_CALCULAN_CONTEXTOS: BloqueDeAyuda[] = [
  {
    titulo: 'Veces por semana',
    texto:
      'Cuanto más usas un contexto, más perfumes espero que tengas para él, pero no en proporción: ir cinco días a la oficina pide algo más del doble de variedad que ir uno, no cinco veces más.',
  },
  {
    titulo: '% de noche',
    texto:
      'Reparte esas veces entre el día y la noche. Si quedas con amigos 2 veces por semana y el 50 % es de noche, cuento una de día y una de noche.',
  },
  {
    titulo: 'De día y de noche',
    texto:
      'Si algo solo te pasa de día, como la oficina, desmarca la noche. Dejo de contar «Oficina de noche» en el registro, las sugerencias, los huecos, el reparto y el viaje.',
  },
  {
    titulo: 'Atemporal',
    texto:
      'Para lo que es igual a cualquier hora y en cualquier estación, como el gimnasio. Ahí solo miro si el perfume está marcado para ese contexto.',
  },
  {
    titulo: 'Real',
    texto:
      'Lo que dicen tus registros de los últimos 90 días (o desde el primero, si llevas menos): en cuántas ocasiones por semana has usado ese contexto. Dos perfumes para la misma cita cuentan como una. Si se aleja mucho de lo que has puesto, corrígelo.',
  },
];
