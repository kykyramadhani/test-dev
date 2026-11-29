<?php

declare(strict_types=1);

namespace App\Controllers;

use App\Core\Request;
use App\Core\Response;

final class PageController
{
    private const DEFAULT_PAGE = 'karyawan';

    private array $resources;

    public function __construct()
    {
        $this->resources = require BASE_PATH . '/app/resources.php';
    }

    public function home(Request $request): void
    {
        Response::redirect(url(self::DEFAULT_PAGE));
    }

    public function show(Request $request, string $page): void
    {
        if (!array_key_exists($page, $this->resources)) {
            Response::view('errors/404', [], 404);

            return;
        }

        Response::view('layout', [
            'menu' => $this->resources,
            'active' => $page,
            'title' => $this->resources[$page]['title'],
        ]);
    }
}
