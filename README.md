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
