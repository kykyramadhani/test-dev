<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Core\Request;
use App\Models\AnggotaModel;

final class AnggotaController extends ResourceController
{
    private AnggotaModel $anggota;

    public function __construct()
    {
        $this->anggota = new AnggotaModel();
        $this->model = $this->anggota;
        $this->label = 'anggota';
        $this->idField = 'AnggotaID';
        $this->rules = AnggotaModel::RULES;
    }

    public function laporan(Request $request): void
    {
        $rules = ['branch' => ['Cabang', 'max:10']];
        $query = $this->collect($request->query(), $rules);

        if (!$this->passes($query, $rules)) {
            return;
        }

        $this->handle(function () use ($query): void {
            $this->respond(
                $this->anggota->laporanPlafond($query['branch']),
                'Laporan plafond per cabang berhasil diambil.'
            );
        });
    }

    protected function prepare(array $data, bool $isNew): array
    {
        $data['isValid'] = $this->bit($data['isValid'], $isNew ? 0 : null);

        return $data;
    }
}
