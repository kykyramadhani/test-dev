# Test Developer Staff 2026

Aplikasi master data karyawan dengan PHP 8, JavaScript, dan SQL Server 2016.

## Status

Status pengerjaan: database, backend API, dan frontend selesai.

## Struktur

- `database/` berisi script SQL: schema, index, view, stored procedure, dan data contoh.
- `app/Core/` berisi router, request, response, validator, dan koneksi database.
- `app/Models/` berisi satu model per tabel. Setiap model memanggil stored procedure miliknya sendiri.
- `app/Controllers/Api/` berisi satu controller per tabel dgn lima aksi: daftar, detail, tambah, ubah, hapus.
- `app/Controllers/PageController.php` dan `app/Views/` menyajikan halaman HTML dgn satu layout bersama.
- `public/` berisi front controller `index.php` serta file JavaScript dan CSS.

## Penyesuaian Tipe Kolom

Tidak ada tipe kolom yg diubah. Setiap pasangan foreign key sudah memakai tipe dan panjang yang sama dgn kolom yang dirujuk:

| Foreign key | Kolom anak | Kolom induk | Tipe |
|---|---|---|---|
| `FK_Karyawan_Branch` | `Karyawan.BranchID` | `Branch.BranchID` | `varchar(10)` |
| `FK_Karyawan_Departments` | `Karyawan.Dept_ID` | `Departments.dept_id` | `nchar(16)` |
| `FK_Karyawan_TblOffice` | `Karyawan.OfficeID` | `TblOffice.OfficeID` | `nchar(8)` |
| `FK_Karyawan_TblPosition` | `Karyawan.PositionID` | `TblPosition.PositionID` | `nchar(16)` |
| `FK_DetailKaryawan_Karyawan` | `DetailKaryawan.KaryawanID` | `Karyawan.KaryawanID` | `varchar(10)` |
| `FK_DetailKaryawan_TblMaritalStatus` | `DetailKaryawan.MaritalStatus` | `TblMaritalStatus.MaritalStatusID` | `varchar(10)` |
| `FK_DetailKaryawan_TblGenderType` | `DetailKaryawan.Gender` | `TblGenderType.GenderTypeID` | `varchar(10)` |
| `FK_Anggota_Branch` | `Anggota.BranchID` | `Branch.BranchID` | `varchar(10)` |
| `FK_Anggota_Karyawan` | `Anggota.KaryawanID` | `Karyawan.KaryawanID` | `varchar(10)` |
| `FK_Anggota_TblPlafond` | `Anggota.Plafond` | `TblPlafond.PlafondID` | `nchar(16)` |
| `FK_Departments_Departments` | `Departments.dept_parentid` | `Departments.dept_id` | `nchar(16)` |

Penyesuaian lain di luar tipe data:

- Kolom primary key dan foreign key di `Karyawan` dan `Anggota` dibuat `NOT NULL`. Kolom yang boleh kosong hanya `Branch.BranchAddress`, `Departments.dept_parentid` (utk departemen paling atas), dan kolom `DetailKaryawan` selain `KaryawanID`, `FirstName`, dan `ModifiedDate`.
- `EmailAddress` dibuat nullable. Keunikanya dijaga oleh unique filtered index `UX_DetailKaryawan_EmailAddress` di `02_index.sql`, karena unique constraint biasa hanya mengizinkan satu baris bernilai `NULL`.
- Ada tiga CHECK constraint: `CK_TblPlafond_Amount` (Amount tdk boleh negatif), `CK_DetailKaryawan_EmailAddress` (format email dasar), dan `CK_Departments_dept_parentid` (departemen tidak boleh menjadi induk dirinya sendiri).
- Sesuai soal, `Karyawan` dan `Departments` tidak punya kolom `ModifiedDate`. Karena itu `usp_Karyawan_Update` memperbarui `ModifiedDate` di `DetailKaryawan`.

## Endpoint API

Pola yg sama berlaku utk setiap tabel. Hanya method GET dan POST yang dipakai.

| Method | URL | Fungsi |
|---|---|---|
| GET | `/api/{tabel}?search=&page=&size=` | Daftar data |
| GET | `/api/{tabel}/{id}` | Detail satu data |
| POST | `/api/{tabel}/add` | Tambah data |
| POST | `/api/{tabel}/update/{id}` | Ubah data |
| POST | `/api/{tabel}/delete/{id}` | Hapus data |

Nilai `{tabel}`: `karyawan`, `detail-karyawan`, `anggota`, `branch`, `departments`, `office`, `position`, `plafond`, `gender-type`, `marital-status`.

- `GET /api/karyawan` menerima filter tambahan `branch` dan `active` (`1` atau `0`), lalu memanggil `usp_Karyawan_GetPaged`. Ukuran halaman default 10 dan maksimal 100.
- `POST /api/karyawan/add` dan `/update/{id}` menyimpan `Karyawan` dan `DetailKaryawan` sekaligus lewat `usp_Karyawan_Save`.
- `POST /api/anggota/delete/{id}` melakukan soft delete (`void = 1`).
- Endpoint tambahan: `GET /api/departments/tree?root=` utk hierarki departemen dan `GET /api/anggota/laporan?branch=` untuk laporan plafond per cabang.
- Body request bisa berupa JSON atau form. Semua respons berformat `{ "status": true/false, "message": "...", "data": ... }`.

## Execution Plan

Query uji di `database/uji_execution_plan.sql` memakai Index Seek pada `IX_Karyawan_Isactive_BranchID`, bukan Table Scan.

![Execution plan query uji](database/execution_plan.png)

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

## Git

### Apa beda `git fetch` dan `git pull`?

`git fetch` hanya mengunduh commit, branch, dan tag terbaru dari remote ke referensi seperti `origin/main`. Branch lokal dan isi folder kerja tdk berubah, sehinga perubahan dari remote bisa diperiksa dulu, misalnya dgn `git log main..origin/main`.

`git pull` adalah `git fetch` ditambah penggabungan ke branch yang sedang aktif. Secara default penggabungannya memakai merge, sedangkan `git pull --rebase` memakai rebase. Karena langsung mengubah branch lokal, `git pull` bisa menimbulkan konflik.

### Apa beda `git reset --hard` dan `git revert`, dan kapan masing-masing aman dipakai?

`git reset --hard <commit>` memindahkan branch ke commit yg dituju dan membuang semua perubahan di stage maupun folder kerja. Commit sesudahnya hilang dari branch. Perintah ini aman hanya utk commit lokal yang belum dipush dan tidak dipakai orang lain, serta ketika perubahan yang belum dicommit memang mau dibuang.

`git revert <commit>` membuat commit baru yang isinya kebalikan dari commit lama, sehingga riwayat tetap utuh. Perintah ini aman utk commit yang sudah dipush atau ada di branch yg dipakai bersama. Contohnya di repo ini: `51f3b9d` membatalkan `98fa227` yang sudah ada di GitHub.

### Apa beda merge dan rebase, dan kapan rebase tidak boleh dipakai?

Merge menggabungkan dua riwayat dan biasanya menghasilkan merge commit dgn dua parent. Semua commit lama tetap seperti aslinya.

Rebase memindahkan commit sebuah branch ke atas base yang baru dengan cara membuat ulang commit tsb. Hash commitnya berubah dan riwayatnya jadi lurus tanpa merge commit.

Rebase tidak boleh dipakai pada commit yang sudah dipush ke branch yang dipakai bersama. Hash yang berubah memaksa force push, dan riwayat orang lain yang sudah mengambil commit lama jadi tidak cocok. Di repo ini, `feature/backend` sudah dipush, jadi pembaruan dari `main` dimasukkan dgn merge (`b93f49e`). Rebase `feature/frontend` dilakukan ketika commit barunya belum dipush.

### Bagaimana mengembalikan commit yang "hilang" setelah `reset --hard`?

Git mencatat setiap perpindahan `HEAD` (commit, checkout, reset, rebase) di reflog lokal. Caranya:

```
git reflog
git reset --hard HEAD@{1}
```

`git reflog` menampilkan posisi `HEAD` sebelum reset, misalnya `HEAD@{1}` atau hash commitnya. Branch bisa dikembalikan ke posisi itu dgn `git reset --hard`, atau commit tsb diselamatkan ke branch baru dengan `git branch pemulihan <hash>`.

Reflog hanya ada di komputer lokal dan bisa expire (default 90hari), jadi pemulihan sebaiknya segera dilakukan. Perubahan yang belum pernah dicommit tidak tercatat di reflog dan tdk bisa dikembalikan dgn cara ini.
