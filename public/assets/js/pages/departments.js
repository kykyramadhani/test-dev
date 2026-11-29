'use strict';

CrudPage.init({
    resource: 'departments',
    title: 'Departemen',
    idField: 'dept_id',
    displayField: 'dept_name',
    columns: [
        { field: 'dept_id', label: 'ID Departemen' },
        { field: 'dept_name', label: 'Nama Departemen' },
        { field: 'dept_parentname', label: 'Departemen Induk' },
    ],
    fields: [
        { name: 'dept_id', label: 'ID Departemen', required: true, maxLength: 16 },
        { name: 'dept_name', label: 'Nama Departemen', required: true, maxLength: 100 },
        {
            name: 'dept_parentid',
            label: 'Departemen Induk',
            type: 'select',
            placeholder: 'Tanpa induk',
            source: CrudPage.sources.departments,
            col: 12,
        },
    ],
});
