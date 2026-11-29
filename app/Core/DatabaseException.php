<?php

declare(strict_types=1);

namespace App\Core;

use PDOException;
use RuntimeException;
use Throwable;

final class DatabaseException extends RuntimeException
{
    private const NOT_FOUND = 50003;

    private int $status;

    public function __construct(string $message, int $status, int $code = 0, ?Throwable $previous = null)
    {
        parent::__construct($message, $code, $previous);
        $this->status = $status;
    }

    public static function fromPdo(PDOException $exception): self
    {
        $errorNumber = (int) ($exception->errorInfo[1] ?? 0);
        $rawMessage = (string) ($exception->errorInfo[2] ?? $exception->getMessage());

        if ($errorNumber >= 50000 && $errorNumber < 60000) {
            $status = $errorNumber === self::NOT_FOUND ? 404 : 409;

            return new self(self::clean($rawMessage), $status, $errorNumber, $exception);
        }

        return match ($errorNumber) {
            2601, 2627 => new self('Data dengan ID atau nilai unik yang sama sudah ada.', 409, $errorNumber, $exception),
            547 => new self('Data tidak dapat diproses karena masih berelasi dengan data lain.', 409, $errorNumber, $exception),
            2628, 8152 => new self('Data melebihi panjang maksimum kolom.', 422, $errorNumber, $exception),
            default => new self('Terjadi kesalahan pada database.', 500, $errorNumber, $exception),
        };
    }

    public function status(): int
    {
        return $this->status;
    }

    private static function clean(string $message): string
    {
        return trim((string) preg_replace('/^(\s*\[[^\]]*\])+\s*/', '', $message));
    }
}
