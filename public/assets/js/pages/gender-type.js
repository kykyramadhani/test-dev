'use strict';

CrudPage.init({
    resource: 'gender-type',
    title: 'Gender',
    idField: 'GenderTypeID',
    displayField: 'GenderTypeDescription',
    columns: [
        { field: 'GenderTypeID', label: 'ID Gender' },
        { field: 'GenderTypeDescription', label: 'Deskripsi' },
    ],
    fields: [
        { name: 'GenderTypeID', label: 'ID Gender', required: true, maxLength: 10 },
        { name: 'GenderTypeDescription', label: 'Deskripsi', required: true, maxLength: 50 },
    ],
});
