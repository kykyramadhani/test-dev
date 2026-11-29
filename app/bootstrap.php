<?php

declare(strict_types=1);

use App\Core\Env;
use App\Core\Request;
use App\Core\Response;
use App\Core\Router;

define('BASE_PATH', dirname(__DIR__));

spl_autoload_register(static function (string $class): void {
    $prefix = 'App\\';

    if (!str_starts_with($class, $prefix)) {
        return;
    }

    $file = __DIR__ . '/' . str_replace('\\', '/', substr($class, strlen($prefix))) . '.php';

    if (is_file($file)) {
        require $file;
    }
});

require __DIR__ . '/helpers.php';

Env::load(BASE_PATH . '/.env');

date_default_timezone_set(Env::get('APP_TIMEZONE', 'Asia/Jakarta') ?? 'Asia/Jakarta');
ini_set('display_errors', '0');

$request = Request::capture();

set_error_handler(static function (int $severity, string $message, string $file, int $line): bool {
    if ((error_reporting() & $severity) === 0) {
        return false;
    }

    throw new ErrorException($message, 0, $severity, $file, $line);
});

set_exception_handler(static function (Throwable $exception) use ($request): void {
    error_log((string) $exception);

    if ($request->isApi()) {
        $detail = Env::bool('APP_DEBUG') ? ['error' => $exception->getMessage()] : null;
        Response::json(false, 'Terjadi kesalahan pada server.', $detail, 500);

        return;
    }

    Response::view('errors/500', [], 500);
});

$router = new Router();

require __DIR__ . '/routes.php';

$router->dispatch($request);
