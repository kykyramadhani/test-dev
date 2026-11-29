'use strict';

CrudPage.init({
    resource: 'branch',
    title: 'Cabang',
    idField: 'BranchID',
    displayField: 'BranchFullName',
    columns: [
        { field: 'BranchID', label: 'ID Cabang' },
        { field: 'BranchFullName', label: 'Nama Cabang' },
        { field: 'BranchAddress', label: 'Alamat' },
    ],
    fields: [
        { name: 'BranchID', label: 'ID Cabang', required: true, maxLength: 10 },
        { name: 'BranchFullName', label: 'Nama Cabang', required: true, maxLength: 100 },
        { name: 'BranchAddress', label: 'Alamat', type: 'textarea', maxLength: 200, col: 12 },
    ],
});
