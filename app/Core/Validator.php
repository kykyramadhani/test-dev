<?php

declare(strict_types=1);

namespace App\Core;

use DateTimeImmutable;
use InvalidArgumentException;

final class Validator
{
    public static function make(array $data, array $rules): array
    {
        $errors = [];

        foreach ($rules as $field => [$label, $ruleString]) {
            $messages = self::check($data[$field] ?? null, $label, explode('|', $ruleString));

            if ($messages !== []) {
                $errors[$field] = $messages;
            }
        }

        return $errors;
    }

    private static function check(mixed $value, string $label, array $rules): array
    {
        if (is_array($value) || is_object($value)) {
            return ["{$label} tidak valid."];
        }

        if ($value === null || (is_string($value) && trim($value) === '')) {
            return in_array('required', $rules, true) ? ["{$label} wajib diisi."] : [];
        }

        $text = is_bool($value) ? ($value ? '1' : '0') : trim((string) $value);
        $messages = [];

        foreach ($rules as $rule) {
            [$name, $parameter] = array_pad(explode(':', $rule, 2), 2, '');
            $message = self::apply($name, $parameter, $text, $label);

            if ($message !== null) {
                $messages[] = $message;
            }
        }

        return $messages;
    }

    private static function apply(string $name, string $parameter, string $text, string $label): ?string
    {
        return match ($name) {
            'required' => null,
            'max' => mb_strlen($text) > (int) $parameter ? "{$label} maksimal {$parameter} karakter." : null,
            'email' => filter_var($text, FILTER_VALIDATE_EMAIL) === false ? "{$label} tidak valid." : null,
            'date' => self::toDate($text) === null ? "{$label} harus berformat YYYY-MM-DD." : null,
            'not_future' => self::isFuture($text) ? "{$label} tidak boleh melebihi hari ini." : null,
            'numeric' => !is_numeric($text) ? "{$label} harus berupa angka." : null,
            'integer' => filter_var($text, FILTER_VALIDATE_INT) === false ? "{$label} harus berupa bilangan bulat." : null,
            'min' => is_numeric($text) && (float) $text < (float) $parameter ? "{$label} minimal {$parameter}." : null,
            'max_value' => is_numeric($text) && (float) $text > (float) $parameter ? "{$label} maksimal {$parameter}." : null,
            'boolean' => !in_array(strtolower($text), ['0', '1', 'true', 'false'], true) ? "{$label} harus bernilai 0 atau 1." : null,
            default => throw new InvalidArgumentException("Aturan validasi tidak dikenal: {$name}"),
        };
    }

    private static function toDate(string $text): ?DateTimeImmutable
    {
        $date = DateTimeImmutable::createFromFormat('!Y-m-d', $text);

        return $date !== false && $date->format('Y-m-d') === $text ? $date : null;
    }

    private static function isFuture(string $text): bool
    {
        $date = self::toDate($text);

        return $date !== null && $date > new DateTimeImmutable('today');
    }
}
