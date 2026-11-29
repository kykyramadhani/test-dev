<?php

declare(strict_types=1);

namespace App\Controllers\Api;

use App\Core\Request;
use App\Models\ResourceModel;

abstract class ResourceController extends ApiController
{
    protected ResourceModel $model;
    protected string $label;
    protected string $idField;
    protected array $rules;

    public function index(Request $request): void
    {
        $query = $this->listQuery($request->query());

        if ($query === null) {
            return;
        }

        $this->handle(function () use ($query): void {
            $rows = $this->model->getList($query['search']);

            $this->respond(
                $this->paginate($rows, $query['page'], $query['size']),
                "Data {$this->label} berhasil diambil."
            );
        });
    }

    public function show(Request $request, string $id): void
    {
        if (!$this->validId($id)) {
            return;
        }

        $this->handle(function () use ($id): void {
            $row = $this->model->find($id);

            if ($row === null) {
                $this->fail(ucfirst($this->label) . ' tidak ditemukan.', 404);

                return;
            }

            $this->respond($row, ucfirst($this->label) . ' berhasil diambil.');
        });
    }

    public function store(Request $request): void
    {
        $data = $this->collect($request->body(), $this->rules);

        if (!$this->passes($data, $this->rules)) {
            return;
        }

        $data = $this->prepare($data, true);

        $this->handle(function () use ($data): void {
            $this->model->insert($data);

            $this->respond(
                $this->model->find((string) $data[$this->idField]),
                ucfirst($this->label) . ' berhasil ditambahkan.',
                201
            );
        });
    }

    public function update(Request $request, string $id): void
    {
        $data = array_merge($this->collect($request->body(), $this->rules), [$this->idField => $id]);

        if (!$this->passes($data, $this->rules)) {
            return;
        }

        $data = $this->prepare($data, false);

        $this->handle(function () use ($id, $data): void {
            $this->model->update($id, $data);

            $this->respond($this->model->find($id), ucfirst($this->label) . ' berhasil diperbarui.');
        });
    }

    public function destroy(Request $request, string $id): void
    {
        if (!$this->validId($id)) {
            return;
        }

        $this->handle(function () use ($id): void {
            $this->model->delete($id);

            $this->respond([$this->idField => $id], ucfirst($this->label) . ' berhasil dihapus.');
        });
    }

    protected function prepare(array $data, bool $isNew): array
    {
        return $data;
    }

    private function validId(string $id): bool
    {
        return $this->passes([$this->idField => $id], [$this->idField => $this->rules[$this->idField]]);
    }
}
