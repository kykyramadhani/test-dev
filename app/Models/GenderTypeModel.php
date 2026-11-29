<?php

declare(strict_types=1);

namespace App\Models;

final class GenderTypeModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'GenderTypeID' => ['ID gender', 'required|max:10'],
        'GenderTypeDescription' => ['Deskripsi gender', 'required|max:50'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_TblGenderType_GetList @GenderTypeID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_TblGenderType_GetList @GenderTypeID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblGenderType_Insert @GenderTypeID = ?, @GenderTypeDescription = ?',
            [$data['GenderTypeID'], $data['GenderTypeDescription']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblGenderType_Update @GenderTypeID = ?, @GenderTypeDescription = ?',
            [$id, $data['GenderTypeDescription']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_TblGenderType_Delete @GenderTypeID = ?', [$id]);
    }
}
