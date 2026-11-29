# Test Developer Staff 2026

Aplikasi master data karyawan dengan PHP 8, JavaScript, dan SQL Server 2016.

## Status

Status pengerjaan: database, backend API, dan frontend selesai.

## Struktur

- `database/` berisi script SQL: schema, index, view, stored procedure, dan data contoh.

## Kebutuhan

- PHP 8.x dengan extension `pdo_sqlsrv`
- Microsoft ODBC Driver 17 for SQL Server
- SQL Server 2016 atau lebih baru (database memakai compatibility level 130)

## Cara Instal

1. Clone repository ini.
2. Jalankan script SQL di SSMS atau `sqlcmd -I` dengan urutan berikut:
   1. `database/01_schema.sql`
   2. `database/02_index.sql`
   3. `database/data_contoh.sql`
   4. `database/03_views.sql`
   5. `database/04_procedures.sql`
3. Salin `.env.example` menjadi `.env`, lalu isi `DB_HOST`, `DB_PORT`, `DB_USERNAME`, dan `DB_PASSWORD`.

## Cara Menjalankan

```
php -S localhost:8000 -t public public/index.php
```

Buka `http://localhost:8000` di browser. Untuk Apache atau XAMPP, arahkan document root ke folder `public/` dan aktifkan `mod_rewrite`.
