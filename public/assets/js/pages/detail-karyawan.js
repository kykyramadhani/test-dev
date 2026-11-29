'use strict';

CrudPage.init({
    resource: 'detail-karyawan',
    title: 'Detail Karyawan',
    idField: 'KaryawanID',
    displayField: 'NamaLengkap',
    columns: [
        { field: 'KaryawanID', label: 'ID' },
        { field: 'NamaLengkap', label: 'Nama Lengkap' },
        { field: 'EmailAddress', label: 'Email' },
        { field: 'HP', label: 'HP' },
        { field: 'BirthDate', label: 'Tanggal Lahir', format: 'date' },
        { field: 'GenderTypeDescription', label: 'Gender' },
        { field: 'MaritalStatusDescription', label: 'Status Pernikahan' },
    ],
    fields: [
        {
            name: 'KaryawanID',
            label: 'ID Karyawan',
            type: 'lookup',
            required: true,
            maxLength: 10,
            source: CrudPage.sources.karyawan,
            col: 12,
        },
        ...CrudPage.presets.detailKaryawan,
    ],
});
