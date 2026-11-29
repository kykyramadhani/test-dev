<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Core\DatabaseException;
use App\Core\Response;
use App\Core\Validator;

abstract class ApiController
{
    private const LIST_RULES = [
        'search' => ['Pencarian', 'max:100'],
        'page' => ['Halaman', 'integer|min:1'],
        'size' => ['Jumlah per halaman', 'integer|min:1|max_value:100'],
    ];

    protected function respond(mixed $data, string $message, int $httpCode = 200): void
    {
        Response::json(true, $message, $data, $httpCode);
    }

    protected function fail(string $message, int $httpCode, mixed $data = null): void
    {
        Response::json(false, $message, $data, $httpCode);
    }

    protected function handle(callable $action): void
    {
        try {
            $action();
        } catch (DatabaseException $exception) {
            $this->fail($exception->getMessage(), $exception->status());
        }
    }

    protected function collect(array $source, array $rules): array
    {
        $data = [];

        foreach (array_keys($rules) as $field) {
            $value = $source[$field] ?? null;

            if (is_string($value)) {
                $value = trim($value);
                $value = $value === '' ? null : $value;
            }

            $data[$field] = $value;
        }

        return $data;
    }

    protected function passes(array $data, array $rules): bool
    {
        $errors = Validator::make($data, $rules);

        if ($errors === []) {
            return true;
        }

        $this->fail('Data yang dikirim tidak valid.', 422, $errors);

        return false;
    }

    protected function listQuery(array $query, array $extraRules = [], ?int $defaultSize = null): ?array
    {
        $rules = self::LIST_RULES + $extraRules;
        $data = $this->collect($query, $rules);

        if (!$this->passes($data, $rules)) {
            return null;
        }

        $data['page'] = $data['page'] === null ? 1 : (int) $data['page'];
        $data['size'] = $data['size'] === null ? $defaultSize : (int) $data['size'];

        return $data;
    }

    protected function paginate(array $rows, int $page, ?int $size): array
    {
        $total = count($rows);
        $size = $size ?? max($total, 1);

        return $this->pageResult(array_slice($rows, ($page - 1) * $size, $size), $page, $size, $total);
    }

    protected function pageResult(array $items, int $page, int $size, int $total): array
    {
        return [
            'items' => $items,
            'page' => $page,
            'size' => $size,
            'total' => $total,
            'totalPages' => (int) ceil($total / max($size, 1)),
        ];
    }

    protected function bit(mixed $value, ?int $default): ?int
    {
        if ($value === null) {
            return $default;
        }

        if (is_bool($value)) {
            return $value ? 1 : 0;
        }

        return in_array(strtolower((string) $value), ['1', 'true'], true) ? 1 : 0;
    }
}
