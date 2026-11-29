<?php

declare(strict_types=1);

namespace App\Models;

use App\Core\Database;
use App\Core\DatabaseException;
use PDO;
use PDOException;
use PDOStatement;

abstract class BaseModel
{
    protected function select(string $sql, array $params = []): array
    {
        return $this->guard(function () use ($sql, $params): array {
            $statement = $this->prepare($sql, $params);
            $statement->execute();
            $rows = $statement->fetchAll(PDO::FETCH_ASSOC);
            $statement->closeCursor();

            return $rows;
        });
    }

    protected function selectOne(string $sql, array $params = []): ?array
    {
        return $this->select($sql, $params)[0] ?? null;
    }

    protected function execute(string $sql, array $params = []): void
    {
        $this->guard(function () use ($sql, $params): void {
            $statement = $this->prepare($sql, $params);
            $statement->execute();
            $statement->closeCursor();
        });
    }

    protected function prepare(string $sql, array $params): PDOStatement
    {
        $statement = Database::connection()->prepare($sql);
        $position = 1;

        foreach ($params as $value) {
            if (is_bool($value)) {
                $value = (int) $value;
            }

            $type = match (true) {
                $value === null => PDO::PARAM_NULL,
                is_int($value) => PDO::PARAM_INT,
                default => PDO::PARAM_STR,
            };

            $statement->bindValue($position++, $value, $type);
        }

        return $statement;
    }

    protected function guard(callable $callback): mixed
    {
        try {
            return $callback();
        } catch (PDOException $exception) {
            throw DatabaseException::fromPdo($exception);
        }
    }
}
