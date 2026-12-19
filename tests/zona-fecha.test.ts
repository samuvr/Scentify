import { describe, expect, it } from 'vitest';
import { esquemaPerfume } from '@/dominio/esquemas';
import { fechaEnZona } from '@/dominio/zona';

describe('fechaEnZona', () => {
  it('da AAAA-MM-DD en la zona pedida', () => {
    const ahora = new Date('2026-12-18T23:30:00Z');
    expect(fechaEnZona('Europe/Madrid', ahora)).toBe('2026-12-19');
    expect(fechaEnZona('America/New_York', ahora)).toBe('2026-12-18');
  });
});

describe('fecha de compra', () => {
  const fecha = esquemaPerfume.shape.fechaCompra;
  it('acepta una fecha real y rechaza las que no existen', () => {
    expect(fecha.safeParse('2024-02-29').success).toBe(true);
    expect(fecha.safeParse('2025-02-30').success).toBe(false);
    expect(fecha.safeParse('2025-13-45').success).toBe(false);
    expect(fecha.safeParse(null).success).toBe(true);
  });
});

describe('tope de la hora del recordatorio', () => {
  it('21 con el cron diario y 23 con la pasada horaria', async () => {
    const { horaMaximaSegun } = await import('@/servicios/recordatorio');
    expect(horaMaximaSegun(undefined)).toBe(21);
    expect(horaMaximaSegun('0')).toBe(21);
    expect(horaMaximaSegun('1')).toBe(23);
  });
});
