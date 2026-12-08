import cds from '@sap/cds';

export default class PagosService extends cds.ApplicationService {
  init() {
    const { Pagos } = this.entities;

    // Implementación de la función obtenerPagos(): lee todos los pagos ordenados por fecha
    this.on('obtenerPagos', async () => {
      return SELECT.from(Pagos).orderBy('fecha desc');
    });

    return super.init();
  }
}