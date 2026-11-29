'use strict';

CrudPage.init({
    resource: 'position',
    title: 'Posisi',
    idField: 'PositionID',
    displayField: 'PositionDescription',
    columns: [
        { field: 'PositionID', label: 'ID Posisi' },
        { field: 'PositionDescription', label: 'Deskripsi' },
    ],
    fields: [
        { name: 'PositionID', label: 'ID Posisi', required: true, maxLength: 16 },
        { name: 'PositionDescription', label: 'Deskripsi', required: true, maxLength: 100 },
    ],
});
