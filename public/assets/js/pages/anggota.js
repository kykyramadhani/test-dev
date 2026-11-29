'use strict';

CrudPage.init({
    resource: 'anggota',
    title: 'Anggota',
    idField: 'AnggotaID',
    displayField: 'NamaLengkap',
    columns: [
        { field: 'AnggotaID', label: 'ID Anggota' },
        { field: 'KaryawanID', label: 'ID Karyawan' },
        { field: 'NamaLengkap', label: 'Nama Lengkap' },
        { field: 'BranchFullName', label: 'Cabang' },
        { field: 'PlafondDescription', label: 'Plafond' },
        { field: 'Amount', label: 'Amount', format: 'currency', className: 'text-end' },
        { field: 'isValid', label: 'Valid', format: 'boolean', badge: { Ya: 'success', Tidak: 'warning' } },
        { field: 'ModifiedDate', label: 'Diperbarui', format: 'date' },
    ],
    fields: [
        { name: 'AnggotaID', label: 'ID Anggota', required: true, maxLength: 20 },
        { name: 'BranchID', label: 'Cabang', type: 'select', required: true, source: CrudPage.sources.branch },
        {
            name: 'KaryawanID',
            label: 'Karyawan',
            type: 'lookup',
            required: true,
            maxLength: 10,
            source: CrudPage.sources.karyawan,
        },
        { name: 'Plafond', label: 'Plafond', type: 'select', required: true, source: CrudPage.sources.plafond },
        { name: 'isValid', label: 'Anggota valid', type: 'checkbox', default: 0 },
    ],
});
