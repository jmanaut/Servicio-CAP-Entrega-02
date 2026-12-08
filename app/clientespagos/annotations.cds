using PagosService as service from '../../srv/pagos-service';

// ============================================================
// LISTADO DE CLIENTES (List Report)
// ============================================================
annotate service.Clientes with @(
    UI.HeaderInfo      : {
        TypeName       : 'Cliente',
        TypeNamePlural : 'Clientes',
        Title          : { Value: nombre },
        Description    : { Value: ciudad }
    },
    UI.SelectionFields : [ ciudad ],
    UI.LineItem        : [
        { Value: ID,     Label: 'ID' },
        { Value: nombre, Label: 'Cliente' },
        { Value: email,  Label: 'Email' },
        { Value: ciudad, Label: 'Ciudad' },
        { Value: estado, Label: 'Estado' }
    ],

// ============================================================
// DETALLE DEL CLIENTE (Object Page) con la tabla de sus pagos
// ============================================================
    UI.FieldGroup #General : {
        Data : [
            { Value: ID,     Label: 'ID' },
            { Value: email,  Label: 'Email' },
            { Value: ciudad, Label: 'Ciudad' },
            { Value: estado, Label: 'Estado' }
        ]
    },
    UI.Facets          : [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'General',
            Label  : 'Datos del cliente',
            Target : '@UI.FieldGroup#General'
        },
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'Pagos',
            Label  : 'Pagos',
            Target : 'pagos/@UI.LineItem'
        }
    ]
);

annotate service.Clientes with {
    ciudad @title: 'Ciudad';
};

// Columnas de la tabla de pagos dentro del detalle del cliente
annotate service.Pagos with @(
    UI.LineItem : [
        { Value: ID,      Label: 'ID pago' },
        { Value: fecha,   Label: 'Fecha' },
        { Value: importe, Label: 'Importe' },
        { Value: moneda,  Label: 'Moneda' },
        { Value: metodo,  Label: 'Método de pago' }
    ]
);