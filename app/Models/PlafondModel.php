<?php

declare(strict_types=1);

namespace App\Models;

final class PlafondModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'PlafondID' => ['ID plafond', 'required|max:16'],
        'Amount' => ['Amount', 'required|numeric|min:0|max_value:922337203685477'],
        'PlafondDescription' => ['Deskripsi plafond', 'required|max:100'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_TblPlafond_GetList @PlafondID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_TblPlafond_GetList @PlafondID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblPlafond_Insert @PlafondID = ?, @Amount = ?, @PlafondDescription = ?',
            [$data['PlafondID'], (string) $data['Amount'], $data['PlafondDescription']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_TblPlafond_Update @PlafondID = ?, @Amount = ?, @PlafondDescription = ?',
            [$id, (string) $data['Amount'], $data['PlafondDescription']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_TblPlafond_Delete @PlafondID = ?', [$id]);
    }
}
