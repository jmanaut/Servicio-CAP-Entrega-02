import cds from '@sap/cds';

export default class NorthwindService extends cds.ApplicationService {
  async init() {
    // Conexión al servicio remoto definido en package.json (cds.requires.Northwind)
    const northwind = await cds.connect.to('Northwind');

    // Las lecturas de Products y Categories se reenvían a Northwind
    this.on('READ', ['Products', 'Categories'], (req) => northwind.run(req.query));

    return super.init();
  }
}