<?php

declare(strict_types=1);

namespace App\Core;

use PDO;
use PDOException;

final class Database
{
    private static ?PDO $connection = null;

    public static function connection(): PDO
    {
        if (self::$connection !== null) {
            return self::$connection;
        }

        if (!in_array('sqlsrv', PDO::getAvailableDrivers(), true)) {
            throw new DatabaseException('Driver pdo_sqlsrv belum terpasang di PHP.', 500);
        }

        try {
            self::$connection = new PDO(
                self::dsn(),
                Env::get('DB_USERNAME', ''),
                Env::get('DB_PASSWORD', ''),
                [
                    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                    PDO::SQLSRV_ATTR_FETCHES_NUMERIC_TYPE => true,
                ]
            );
        } catch (PDOException $exception) {
            throw new DatabaseException('Tidak dapat terhubung ke database.', 500, 0, $exception);
        }

        return self::$connection;
    }

    private static function dsn(): string
    {
        $host = Env::get('DB_HOST', 'localhost') ?? 'localhost';
        $port = Env::get('DB_PORT', '');
        $server = $port !== null && $port !== '' ? "{$host},{$port}" : $host;

        return sprintf(
            'sqlsrv:Server=%s;Database=%s;Driver={%s};Encrypt=%d;TrustServerCertificate=%d',
            $server,
            Env::get('DB_DATABASE', 'DB_TestDeveloper'),
            Env::get('DB_ODBC_DRIVER', 'ODBC Driver 17 for SQL Server'),
            Env::bool('DB_ENCRYPT') ? 1 : 0,
            Env::bool('DB_TRUST_SERVER_CERTIFICATE', true) ? 1 : 0
        );
    }
}
