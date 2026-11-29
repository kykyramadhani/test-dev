<?php

declare(strict_types=1);

use App\Core\Request;

if (!function_exists('e')) {
    function e(mixed $value): string
    {
        return htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }
}

if (!function_exists('url')) {
    function url(string $path = ''): string
    {
        return Request::current()->basePath() . '/' . ltrim($path, '/');
    }
}
