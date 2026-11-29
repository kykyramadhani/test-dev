<?php

declare(strict_types=1);

namespace App\Models;

final class BranchModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'BranchID' => ['ID cabang', 'required|max:10'],
        'BranchFullName' => ['Nama cabang', 'required|max:100'],
        'BranchAddress' => ['Alamat cabang', 'max:200'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_Branch_GetList @BranchID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_Branch_GetList @BranchID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_Branch_Insert @BranchID = ?, @BranchFullName = ?, @BranchAddress = ?',
            [$data['BranchID'], $data['BranchFullName'], $data['BranchAddress']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_Branch_Update @BranchID = ?, @BranchFullName = ?, @BranchAddress = ?',
            [$id, $data['BranchFullName'], $data['BranchAddress']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_Branch_Delete @BranchID = ?', [$id]);
    }
}
