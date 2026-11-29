<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\OfficeModel;

final class OfficeController extends ResourceController
{
    public function __construct()
    {
        $this->model = new OfficeModel();
        $this->label = 'kantor';
        $this->idField = 'OfficeID';
        $this->rules = OfficeModel::RULES;
    }
}
