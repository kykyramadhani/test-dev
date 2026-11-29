<?php

declare(strict_types=1);

namespace App\Models;

interface ResourceModel
{
    public function getList(?string $search = null): array;

    public function find(string $id): ?array;

    public function insert(array $data): void;

    public function update(string $id, array $data): void;

    public function delete(string $id): void;
}
