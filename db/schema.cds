namespace mi.empresa;

using { managed } from '@sap/cds/common';

// Entidad PADRE: un cliente tiene N pagos
entity Clientes : managed {
  key ID        : Integer;
      nombre    : String(100);
      email     : String(100);
      ciudad    : String(50);
      estado    : String(20) default 'Habilitado';   // Habilitado / Deshabilitado
      pagos     : Composition of many Pagos on pagos.cliente = $self;
}

// Entidad HIJA: cada pago pertenece a un cliente
entity Pagos : managed {
  key ID         : Integer;
      cliente    : Association to Clientes;
      fecha      : Date;
      importe    : Decimal(10, 2);
      moneda     : String(3) default 'EUR';
      metodo     : String(20);    // Transferencia / Tarjeta / Recibo
}