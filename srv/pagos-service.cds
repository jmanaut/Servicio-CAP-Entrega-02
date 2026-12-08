using { mi.empresa as db } from '../db/schema';

service PagosService {

  // Solo se exponen los clientes con estado 'Habilitado'
  entity Clientes as projection on db.Clientes where estado = 'Habilitado';

  // Pagos expuestos en solo lectura (se ven desde el cliente en Fiori Elements)
  @readonly
  entity Pagos as projection on db.Pagos;

  // Función: devuelve el listado de todos los pagos guardados
  function obtenerPagos() returns array of Pagos;
}