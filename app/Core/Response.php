<?php

declare(strict_types=1);

namespace App\Core;

final class Response
{
    public static function json(bool $status, string $message, mixed $data = null, int $httpCode = 200): void
    {
        http_response_code($httpCode);
        header('Content-Type: application/json; charset=utf-8');

        echo json_encode(
            ['status' => $status, 'message' => $message, 'data' => $data],
            JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE
        );
    }

    public static function view(string $view, array $data = [], int $httpCode = 200): void
    {
        http_response_code($httpCode);
        header('Content-Type: text/html; charset=utf-8');

        extract($data, EXTR_SKIP);

        require BASE_PATH . '/app/Views/' . $view . '.php';
    }

    public static function redirect(string $location): void
    {
        header('Location: ' . $location, true, 302);
    }
}
