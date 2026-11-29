<?php

declare(strict_types=1);

namespace App\Models;

final class AnggotaModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'AnggotaID' => ['ID anggota', 'required|max:20'],
        'BranchID' => ['Cabang', 'required|max:10'],
        'KaryawanID' => ['Karyawan', 'required|max:10'],
        'Plafond' => ['Plafond', 'required|max:16'],
        'isValid' => ['Status valid', 'boolean'],
    ];

    public function getList(?string $search = null, bool $includeVoid = false): array
    {
        return $this->select(
            'EXEC dbo.usp_Anggota_GetList @AnggotaID = ?, @Search = ?, @IncludeVoid = ?',
            [null, $search, $includeVoid]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_Anggota_GetList @AnggotaID = ?, @Search = ?, @IncludeVoid = ?',
            [$id, null, false]
        );
    }

    public function laporanPlafond(?string $branchId = null): array
    {
        return $this->select('EXEC dbo.usp_Laporan_PlafondPerCabang @BranchID = ?', [$branchId]);
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_Anggota_Insert @AnggotaID = ?, @BranchID = ?, @KaryawanID = ?, @Plafond = ?, @isValid = ?',
            [$data['AnggotaID'], $data['BranchID'], $data['KaryawanID'], $data['Plafond'], $data['isValid']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_Anggota_Update @AnggotaID = ?, @BranchID = ?, @KaryawanID = ?, @Plafond = ?, @isValid = ?',
            [$id, $data['BranchID'], $data['KaryawanID'], $data['Plafond'], $data['isValid']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_Anggota_Delete @AnggotaID = ?', [$id]);
    }
}
