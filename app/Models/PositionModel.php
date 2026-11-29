<?php

declare(strict_types=1);

namespace App\Models;

final class PositionModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'PositionID' => ['ID posisi', 'required|max:16'],
        'PositionDescription' => ['Deskripsi posisi', 'required|max:100'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_TblPosition_GetList @PositionID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_TblPosition_GetList @PositionID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblPosition_Insert @PositionID = ?, @PositionDescription = ?',
            [$data['PositionID'], $data['PositionDescription']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblPosition_Update @PositionID = ?, @PositionDescription = ?',
            [$id, $data['PositionDescription']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_TblPosition_Delete @PositionID = ?', [$id]);
    }
}
