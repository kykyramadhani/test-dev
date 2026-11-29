<?php

declare(strict_types=1);

namespace App\Core;

final class Request
{
    private static ?self $current = null;

    private string $method;
    private string $path;
    private string $basePath;
    private array $query;
    private array $body;

    public function __construct(string $method, string $path, string $basePath, array $query, array $body)
    {
        $this->method = $method;
        $this->path = $path;
        $this->basePath = $basePath;
        $this->query = $query;
        $this->body = $body;
    }

    public static function capture(): self
    {
        $method = strtoupper($_SERVER['REQUEST_METHOD'] ?? 'GET');
        $uriPath = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';
        $basePath = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '/')), '/');

        if ($basePath !== '' && str_starts_with($uriPath, $basePath . '/')) {
            $uriPath = substr($uriPath, strlen($basePath));
        }

        $body = $_POST;
        $contentType = $_SERVER['CONTENT_TYPE'] ?? '';

        if (stripos($contentType, 'application/json') !== false) {
            $decoded = json_decode((string) file_get_contents('php://input'), true);
            $body = is_array($decoded) ? $decoded : [];
        }

        self::$current = new self($method, '/' . trim($uriPath, '/'), $basePath, $_GET, $body);

        return self::$current;
    }

    public static function current(): self
    {
        return self::$current ?? self::capture();
    }

    public function method(): string
    {
        return $this->method;
    }

    public function path(): string
    {
        return $this->path;
    }

    public function basePath(): string
    {
        return $this->basePath;
    }

    public function isApi(): bool
    {
        return $this->path === '/api' || str_starts_with($this->path, '/api/');
    }

    public function query(): array
    {
        return $this->query;
    }

    public function body(): array
    {
        return $this->body;
    }
}
