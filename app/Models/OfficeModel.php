<?php

declare(strict_types=1);

namespace App\Models;

final class OfficeModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'OfficeID' => ['ID kantor', 'required|max:8'],
        'OfficeDescription' => ['Deskripsi kantor', 'required|max:120'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_TblOffice_GetList @OfficeID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_TblOffice_GetList @OfficeID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblOffice_Insert @OfficeID = ?, @OfficeDescription = ?',
            [$data['OfficeID'], $data['OfficeDescription']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblOffice_Update @OfficeID = ?, @OfficeDescription = ?',
            [$id, $data['OfficeDescription']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_TblOffice_Delete @OfficeID = ?', [$id]);
    }
}
