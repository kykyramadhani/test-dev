'use strict';

CrudPage.init({
    resource: 'marital-status',
    title: 'Status Pernikahan',
    idField: 'MaritalStatusID',
    displayField: 'MaritalStatusDescription',
    columns: [
        { field: 'MaritalStatusID', label: 'ID Status' },
        { field: 'MaritalStatusDescription', label: 'Deskripsi' },
    ],
    fields: [
        { name: 'MaritalStatusID', label: 'ID Status', required: true, maxLength: 10 },
        { name: 'MaritalStatusDescription', label: 'Deskripsi', required: true, maxLength: 50 },
    ],
});
