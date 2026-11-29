<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\PositionModel;

final class PositionController extends ResourceController
{
    public function __construct()
    {
        $this->model = new PositionModel();
        $this->label = 'posisi';
        $this->idField = 'PositionID';
        $this->rules = PositionModel::RULES;
    }
}
