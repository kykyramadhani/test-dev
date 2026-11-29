'use strict';

CrudPage.init({
    resource: 'karyawan',
    title: 'Karyawan',
    idField: 'KaryawanID',
    displayField: 'NamaLengkap',
    columns: [
        { field: 'KaryawanID', label: 'ID' },
        { field: 'NamaLengkap', label: 'Nama Lengkap' },
        { field: 'EmailAddress', label: 'Email' },
        { field: 'HP', label: 'HP' },
        { field: 'BranchFullName', label: 'Cabang' },
        { field: 'dept_name', label: 'Departemen' },
        { field: 'PositionDescription', label: 'Posisi' },
        { field: 'Status', label: 'Status', badge: { Aktif: 'success', Nonaktif: 'secondary' } },
    ],
    filters: [
        { name: 'branch', label: 'Filter cabang', placeholder: 'Semua cabang', source: CrudPage.sources.branch },
        { name: 'active', label: 'Filter status', options: [['', 'Semua status'], ['1', 'Aktif'], ['0', 'Nonaktif']] },
    ],
    fields: [
        { type: 'heading', label: 'Data Karyawan' },
        { name: 'KaryawanID', label: 'ID Karyawan', required: true, maxLength: 10, col: 4 },
        { name: 'BranchID', label: 'Cabang', type: 'select', required: true, source: CrudPage.sources.branch, col: 4 },
        { name: 'Isactive', label: 'Karyawan aktif', type: 'checkbox', default: 1, col: 4 },
        { name: 'Dept_ID', label: 'Departemen', type: 'select', required: true, source: CrudPage.sources.departments, col: 4 },
        { name: 'OfficeID', label: 'Kantor', type: 'select', required: true, source: CrudPage.sources.office, col: 4 },
        { name: 'PositionID', label: 'Posisi', type: 'select', required: true, source: CrudPage.sources.position, col: 4 },
        { type: 'heading', label: 'Data Pribadi' },
        ...CrudPage.presets.detailKaryawan,
    ],
});
