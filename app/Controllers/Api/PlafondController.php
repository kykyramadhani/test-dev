<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\PlafondModel;

final class PlafondController extends ResourceController
{
    public function __construct()
    {
        $this->model = new PlafondModel();
        $this->label = 'plafond';
        $this->idField = 'PlafondID';
        $this->rules = PlafondModel::RULES;
    }
}
