<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="base-url" content="<?= e(url()) ?>">
    <title><?= e($title) ?> | Master Data Karyawan</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="<?= e(url('assets/css/app.css')) ?>">
</head>
<body>
<nav class="navbar navbar-expand-xl navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="<?= e(url()) ?>">Master Data Karyawan</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainMenu"
                aria-controls="mainMenu" aria-expanded="false" aria-label="Buka menu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainMenu">
            <ul class="navbar-nav">
                <?php foreach ($menu as $slug => $item): ?>
                    <li class="nav-item">
                        <a class="nav-link<?= $slug === $active ? ' active' : '' ?>"
                           <?= $slug === $active ? 'aria-current="page"' : '' ?>
                           href="<?= e(url($slug)) ?>"><?= e($item['title']) ?></a>
                    </li>
                <?php endforeach; ?>
            </ul>
        </div>
    </div>
</nav>

<main class="container-fluid py-4" id="app" data-resource="<?= e($active) ?>">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <h1 class="h4 mb-0"><?= e($title) ?></h1>
        <button type="button" class="btn btn-primary" id="btnAdd">Tambah</button>
    </div>

    <div class="row g-2 mb-3">
        <div class="col-md-4">
            <input type="search" class="form-control" id="searchInput" placeholder="Cari..." autocomplete="off">
        </div>
        <div class="col-md-8 d-flex flex-wrap gap-2" id="filterContainer"></div>
    </div>

    <div class="table-responsive">
        <table class="table table-striped table-hover align-middle">
            <thead id="tableHead"></thead>
            <tbody id="tableBody"></tbody>
        </table>
    </div>

    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2">
        <small class="text-muted" id="tableInfo"></small>
        <nav aria-label="Navigasi halaman">
            <ul class="pagination mb-0" id="pagination"></ul>
        </nav>
    </div>
</main>

<div class="modal fade" id="formModal" tabindex="-1" aria-labelledby="formTitle" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <form class="modal-content" id="dataForm" novalidate>
            <div class="modal-header">
                <h2 class="modal-title h5" id="formTitle"></h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Tutup"></button>
            </div>
            <div class="modal-body">
                <div class="row g-3" id="formFields"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                <button type="submit" class="btn btn-primary" id="btnSave">
                    <span class="spinner-border spinner-border-sm d-none me-1" aria-hidden="true"></span>
                    <span>Simpan</span>
                </button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="confirmModal" tabindex="-1" aria-labelledby="confirmTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title h5" id="confirmTitle">Konfirmasi Hapus</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Tutup"></button>
            </div>
            <div class="modal-body">
                <p class="mb-0" id="confirmMessage"></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                <button type="button" class="btn btn-danger" id="btnConfirmDelete">
                    <span class="spinner-border spinner-border-sm d-none me-1" aria-hidden="true"></span>
                    <span>Hapus</span>
                </button>
            </div>
        </div>
    </div>
</div>

<div class="toast-container position-fixed top-0 end-0 p-3" id="toastContainer"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="<?= e(url('assets/js/api.js')) ?>"></script>
<script src="<?= e(url('assets/js/crud.js')) ?>"></script>
<script src="<?= e(url('assets/js/pages/' . $active . '.js')) ?>"></script>
</body>
</html>
