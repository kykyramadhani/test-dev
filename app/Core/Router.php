<?php

declare(strict_types=1);

namespace App\Core;

final class Router
{
    private const ALLOWED_METHODS = ['GET', 'POST'];

    private array $routes = [];

    public function get(string $pattern, array $handler): void
    {
        $this->add('GET', $pattern, $handler);
    }

    public function post(string $pattern, array $handler): void
    {
        $this->add('POST', $pattern, $handler);
    }

    public function dispatch(Request $request): void
    {
        $method = $request->method();

        if (!in_array($method, self::ALLOWED_METHODS, true)) {
            $this->methodNotAllowed($request);

            return;
        }

        $pathMatched = false;

        foreach ($this->routes as $route) {
            if (preg_match($route['regex'], $request->path(), $matches) !== 1) {
                continue;
            }

            if ($route['method'] !== $method) {
                $pathMatched = true;

                continue;
            }

            [$class, $action] = $route['handler'];
            $params = array_map('rawurldecode', array_slice($matches, 1));

            (new $class())->{$action}($request, ...$params);

            return;
        }

        if ($pathMatched) {
            $this->methodNotAllowed($request);

            return;
        }

        $this->notFound($request);
    }

    private function add(string $method, string $pattern, array $handler): void
    {
        $segments = array_map(
            static fn (string $segment): string => preg_match('/^\{\w+\}$/', $segment) === 1
                ? '([^/]+)'
                : preg_quote($segment, '#'),
            explode('/', $pattern)
        );

        $this->routes[] = [
            'method' => $method,
            'regex' => '#^' . implode('/', $segments) . '$#',
            'handler' => $handler,
        ];
    }

    private function methodNotAllowed(Request $request): void
    {
        header('Allow: ' . implode(', ', self::ALLOWED_METHODS));

        if ($request->isApi()) {
            Response::json(false, 'Method tidak diizinkan. Gunakan GET untuk membaca dan POST untuk mengubah data.', null, 405);

            return;
        }

        Response::view('errors/404', [], 405);
    }

    private function notFound(Request $request): void
    {
        if ($request->isApi()) {
            Response::json(false, 'Endpoint tidak ditemukan.', null, 404);

            return;
        }

        Response::view('errors/404', [], 404);
    }
}
