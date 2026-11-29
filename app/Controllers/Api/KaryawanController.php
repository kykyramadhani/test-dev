<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Core\Request;
use App\Models\DetailKaryawanModel;
use App\Models\KaryawanModel;

final class KaryawanController extends ResourceController
{
    private const FILTER_RULES = [
        'branch' => ['Cabang', 'max:10'],
        'active' => ['Status aktif', 'boolean'],
    ];

    private const DEFAULT_PAGE_SIZE = 10;

    private KaryawanModel $karyawan;

    public function __construct()
    {
        $this->karyawan = new KaryawanModel();
        $this->model = $this->karyawan;
        $this->label = 'karyawan';
        $this->idField = 'KaryawanID';
        $this->rules = KaryawanModel::RULES + DetailKaryawanModel::RULES;
    }

    public function index(Request $request): void
    {
        $query = $this->listQuery($request->query(), self::FILTER_RULES, self::DEFAULT_PAGE_SIZE);

        if ($query === null) {
            return;
        }

        $this->handle(function () use ($query): void {
            $result = $this->karyawan->getPaged(
                $query['search'],
                $query['branch'],
                $this->bit($query['active'], null),
                $query['page'],
                $query['size']
            );

            $this->respond(
                $this->pageResult($result['items'], $query['page'], $query['size'], $result['total']),
                'Data karyawan berhasil diambil.'
            );
        });
    }

    protected function prepare(array $data, bool $isNew): array
    {
        $data['Isactive'] = $this->bit($data['Isactive'], $isNew ? 1 : null);

        return $data;
    }
}
