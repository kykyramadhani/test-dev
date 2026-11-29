'use strict';

CrudPage.init({
    resource: 'plafond',
    title: 'Plafond',
    idField: 'PlafondID',
    displayField: 'PlafondDescription',
    columns: [
        { field: 'PlafondID', label: 'ID Plafond' },
        { field: 'PlafondDescription', label: 'Deskripsi' },
        { field: 'Amount', label: 'Amount', format: 'currency', className: 'text-end' },
    ],
    fields: [
        { name: 'PlafondID', label: 'ID Plafond', required: true, maxLength: 16 },
        { name: 'Amount', label: 'Amount', type: 'number', required: true, min: 0 },
        { name: 'PlafondDescription', label: 'Deskripsi', required: true, maxLength: 100, col: 12 },
    ],
});
