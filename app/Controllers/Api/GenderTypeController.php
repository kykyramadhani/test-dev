<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\GenderTypeModel;

final class GenderTypeController extends ResourceController
{
    public function __construct()
    {
        $this->model = new GenderTypeModel();
        $this->label = 'gender';
        $this->idField = 'GenderTypeID';
        $this->rules = GenderTypeModel::RULES;
    }
}
