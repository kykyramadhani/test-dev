'use strict';

CrudPage.init({
    resource: 'office',
    title: 'Kantor',
    idField: 'OfficeID',
    displayField: 'OfficeDescription',
    columns: [
        { field: 'OfficeID', label: 'ID Kantor' },
        { field: 'OfficeDescription', label: 'Deskripsi' },
    ],
    fields: [
        { name: 'OfficeID', label: 'ID Kantor', required: true, maxLength: 8 },
        { name: 'OfficeDescription', label: 'Deskripsi', required: true, maxLength: 120 },
    ],
});
