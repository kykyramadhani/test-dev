<?php

declare(strict_types=1);

namespace App\Models;

final class DetailKaryawanModel extends BaseModel implements ResourceModel
{
    public const RULES = [
        'KaryawanID' => ['ID karyawan', 'required|max:10'],
        'FirstName' => ['Nama depan', 'required|max:50'],
        'MiddleName' => ['Nama tengah', 'max:50'],
        'LastName' => ['Nama belakang', 'max:50'],
        'EmailAddress' => ['Email', 'max:50|email'],
        'Phone' => ['Telepon', 'max:50'],
        'BirthDate' => ['Tanggal lahir', 'date|not_future'],
        'BirthPlace' => ['Tempat lahir', 'max:200'],
        'MaritalStatus' => ['Status pernikahan', 'max:10'],
        'Gender' => ['Gender', 'max:10'],
        'Other' => ['Keterangan lain', 'max:60'],
        'HP' => ['Nomor HP', 'max:100'],
    ];

    public function getList(?string $search = null): array
    {
        return $this->select(
            'EXEC dbo.usp_DetailKaryawan_GetList @KaryawanID = ?, @Search = ?',
            [null, $search]
        );
    }

    public function find(string $id): ?array
    {
        return $this->selectOne(
            'EXEC dbo.usp_DetailKaryawan_GetList @KaryawanID = ?, @Search = ?',
            [$id, null]
        );
    }

    public function insert(array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_DetailKaryawan_Insert @KaryawanID = ?, @FirstName = ?, @MiddleName = ?, @LastName = ?,'
            . ' @EmailAddress = ?, @Phone = ?, @BirthDate = ?, @BirthPlace = ?, @MaritalStatus = ?, @Gender = ?,'
            . ' @Other = ?, @HP = ?',
            $this->detailParams($data['KaryawanID'], $data)
        );
    }

    public function update(string $id, array $data): void
    {
        $this->execute(
            'EXEC dbo.usp_DetailKaryawan_Update @KaryawanID = ?, @FirstName = ?, @MiddleName = ?, @LastName = ?,'
            . ' @EmailAddress = ?, @Phone = ?, @BirthDate = ?, @BirthPlace = ?, @MaritalStatus = ?, @Gender = ?,'
            . ' @Other = ?, @HP = ?',
            $this->detailParams($id, $data)
        );
    }

    public function delete(string $id): void
    {
        $this->execute('EXEC dbo.usp_DetailKaryawan_Delete @KaryawanID = ?', [$id]);
    }

    private function detailParams(string $id, array $data): array
    {
        return [
            $id,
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
        ];
    }
}
