<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Core\Request;
use App\Models\DepartmentModel;

final class DepartmentController extends ResourceController
{
    private DepartmentModel $departments;

    public function __construct()
    {
        $this->departments = new DepartmentModel();
        $this->model = $this->departments;
        $this->label = 'departemen';
        $this->idField = 'dept_id';
        $this->rules = DepartmentModel::RULES;
    }

    public function tree(Request $request): void
    {
        $rules = ['root' => ['Departemen induk', 'max:16']];
        $query = $this->collect($request->query(), $rules);

        if (!$this->passes($query, $rules)) {
            return;
        }

        $this->handle(function () use ($query): void {
            $this->respond($this->departments->getTree($query['root']), 'Hierarki departemen berhasil diambil.');
        });
    }
}
