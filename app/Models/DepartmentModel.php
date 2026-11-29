<?php

declare(strict_types=1);

namespace App\Models;

final class DepartmentModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'dept_id' => ['ID departemen', 'required|max:16'],
        'dept_parentid' => ['Departemen induk', 'max:16'],
        'dept_name' => ['Nama departemen', 'required|max:100'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_Departments_GetList @dept_id = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_Departments_GetList @dept_id = ?, @Search = ?',
            [$id, null]
        );
    }

    public function getTree(?string $rootId = null): array
    {
        return $this->select('EXEC dbo.usp_Departments_GetTree @dept_id = ?', [$rootId]);
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_Departments_Insert @dept_id = ?, @dept_parentid = ?, @dept_name = ?',
            [$data['dept_id'], $data['dept_parentid'], $data['dept_name']]
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_Departments_Update @dept_id = ?, @dept_parentid = ?, @dept_name = ?',
            [$id, $data['dept_parentid'], $data['dept_name']]
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_Departments_Delete @dept_id = ?', [$id]);
    }
}
