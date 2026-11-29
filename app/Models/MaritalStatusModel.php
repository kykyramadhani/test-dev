<?php

declare(strict_types=1);

namespace App\Models;

final class MaritalStatusModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'MaritalStatusID' => ['ID status pernikahan', 'required|max:10'],
        'MaritalStatusDescription' => ['Deskripsi status pernikahan', 'required|max:50'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_TblMaritalStatus_GetList @MaritalStatusID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_TblMaritalStatus_GetList @MaritalStatusID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblMaritalStatus_Insert @MaritalStatusID = ?, @MaritalStatusDescription = ?',
            [$data['MaritalStatusID'], $data['MaritalStatusDescription']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblMaritalStatus_Update @MaritalStatusID = ?, @MaritalStatusDescription = ?',
            [$id, $data['MaritalStatusDescription']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_TblMaritalStatus_Delete @MaritalStatusID = ?', [$id]);
    }
}
