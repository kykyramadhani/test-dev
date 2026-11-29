<?php

declare(strict_types=1);

use App\Controllers\Api\AnggotaController;
use App\Controllers\Api\BranchController;
use App\Controllers\Api\DepartmentController;
use App\Controllers\Api\DetailKaryawanController;
use App\Controllers\Api\GenderTypeController;
use App\Controllers\Api\KaryawanController;
use App\Controllers\Api\MaritalStatusController;
use App\Controllers\Api\OfficeController;
use App\Controllers\Api\PlafondController;
use App\Controllers\Api\PositionController;

return [
    'karyawan' => ['title' => 'Karyawan', 'controller' => KaryawanController::class],
    'detail-karyawan' => ['title' => 'Detail Karyawan', 'controller' => DetailKaryawanController::class],
    'anggota' => ['title' => 'Anggota', 'controller' => AnggotaController::class],
    'branch' => ['title' => 'Cabang', 'controller' => BranchController::class],
    'departments' => ['title' => 'Departemen', 'controller' => DepartmentController::class],
    'office' => ['title' => 'Kantor', 'controller' => OfficeController::class],
    'position' => ['title' => 'Posisi', 'controller' => PositionController::class],
    'plafond' => ['title' => 'Plafond', 'controller' => PlafondController::class],
    'gender-type' => ['title' => 'Gender', 'controller' => GenderTypeController::class],
    'marital-status' => ['title' => 'Status Pernikahan', 'controller' => MaritalStatusController::class],
];
