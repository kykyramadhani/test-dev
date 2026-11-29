<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\DetailKaryawanModel;

final class DetailKaryawanController extends ResourceController
{
    public function __construct()
    {
        $this->model = new DetailKaryawanModel();
        $this->label = 'detail karyawan';
        $this->idField = 'KaryawanID';
        $this->rules = DetailKaryawanModel::RULES;
    }
}
