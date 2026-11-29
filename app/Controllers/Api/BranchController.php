<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Models\BranchModel;

final class BranchController extends ResourceController
{
    public function __construct()
    {
        $this->model = new BranchModel();
        $this->label = 'cabang';
        $this->idField = 'BranchID';
        $this->rules = BranchModel::RULES;
    }
}
