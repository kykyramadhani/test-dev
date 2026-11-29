<?php

declare(strict_types=1);

use App\Controllers\Api\AnggotaController;
use App\Controllers\Api\DepartmentController;
use App\Controllers\PageController;

$resources = require __DIR__ . '/resources.php';

$router->get('/', [PageController::class, 'home']);

$router->get('/api/departments/tree', [DepartmentController::class, 'tree']);
$router->get('/api/anggota/laporan', [AnggotaController::class, 'laporan']);

foreach ($resources as $slug => $resource) {
    $controller = $resource['controller'];

    $router->get("/api/{$slug}", [$controller, 'index']);
    $router->get("/api/{$slug}/{id}", [$controller, 'show']);
    $router->post("/api/{$slug}/add", [$controller, 'store']);
    $router->post("/api/{$slug}/update/{id}", [$controller, 'update']);
    $router->post("/api/{$slug}/delete/{id}", [$controller, 'destroy']);
}

$router->get('/{page}', [PageController::class, 'show']);
