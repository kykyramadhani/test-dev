<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\MaritalStatusModel;

final class MaritalStatusController extends ResourceController
{
    public function __construct()
    {
        $this->model = new MaritalStatusModel();
        $this->label = 'status pernikahan';
        $this->idField = 'MaritalStatusID';
        $this->rules = MaritalStatusModel::RULES;
    }
}
