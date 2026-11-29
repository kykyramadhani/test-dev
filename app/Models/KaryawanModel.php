<?php

declare(strict_types=1);

namespace App\Models;

use PDO;

final class KaryawanModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'KaryawanID' => ['ID karyawan', 'required|max:10'],
        'BranchID' => ['Cabang', 'required|max:10'],
        'Isactive' => ['Status aktif', 'boolean'],
        'Dept_ID' => ['Departemen', 'required|max:16'],
        'OfficeID' => ['Kantor', 'required|max:8'],
        'PositionID' => ['Posisi', 'required|max:16'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_Karyawan_GetList @KaryawanID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_Karyawan_GetList @KaryawanID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function getPaged(?string $search, ?string $branchId, ?int $isActive, int $page, int $size): array
    {
        return $this->guard(function () use ($search, $branchId, $isActive, $page, $size): array {
            $totalRows = 0;
            $statement = $this->prepare(
                '{CALL dbo.usp_Karyawan_GetPaged(?, ?, ?, ?, ?, ?)}',
                [$search, $branchId, $isActive, $page, $size]
            );
            $statement->bindParam(6, $totalRows, PDO::PARAM_INT | PDO::PARAM_INPUT_OUTPUT, PDO::SQLSRV_PARAM_OUT_DEFAULT_SIZE);
            $statement->execute();

            $items = $statement->fetchAll(PDO::FETCH_ASSOC);

            while ($statement->nextRowset()) {
            }

            $statement->closeCursor();

            return ['items' => $items, 'total' => (int) $totalRows];
        });
    }

    public function insert(array $data): void
    {
        $this->save($data, true);
    }

    public function update(string $id, array $data): void
    {
        $this->save(array_merge($data, ['KaryawanID' => $id]), false);
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_Karyawan_Delete @KaryawanID = ?', [$id]);
    }

    public function save(array $data, bool $isNew): void
    {
        $this->execute(
            'EXEC dbo.usp_Karyawan_Save @IsNew = ?, @KaryawanID = ?, @BranchID = ?, @Isactive = ?, @Dept_ID = ?,'
            . ' @OfficeID = ?, @PositionID = ?, @FirstName = ?, @MiddleName = ?, @LastName = ?, @EmailAddress = ?,'
            . ' @Phone = ?, @BirthDate = ?, @BirthPlace = ?, @MaritalStatus = ?, @Gender = ?, @Other = ?, @HP = ?',
            [
                $isNew,
                $data['KaryawanID'],
                $data['BranchID'],
                $data['Isactive'],
                $data['Dept_ID'],
                $data['OfficeID'],
                $data['PositionID'],
                $data['FirstName'],
                $data['MiddleName'],
                $data['LastName'],
                $data['EmailAddress'],
                $data['Phone'],
                $data['BirthDate'],
                $data['BirthPlace'],
                $data['MaritalStatus'],
                $data['Gender'],
                $data['Other'],
                $data['HP'],
            ]
        );
    }
}
